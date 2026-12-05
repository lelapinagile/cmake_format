# test: simple
block()
  set(foo 1)
endblock()

# test: scope_for_propagate
block(SCOPE_FOR VARIABLES PROPAGATE foo bar)
  set(foo 1)
  set(bar 2)
endblock()

# test: nested
block()
  if(foo)
    block(SCOPE_FOR POLICIES)
      cmake_policy(SET CMP0077 NEW)
    endblock()
  endif()
endblock()

# test: in_function
function(foo)
  block(PROPAGATE bar)
    set(bar 2)
  endblock()
endfunction()

# test: reindent
#[==[
block()
set(foo 1)
endblock()
]==]
block()
  set(foo 1)
endblock()
