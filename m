Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875284;
	b=E7Hi8enV8JBWwWsVpCJJzNTgOqo/GXwrwgVNScRx9SG7ojyY5uXsu6r34O2ZWGOm6PuV
	 qt58CE+SCqOnlUa7WCrhxN5aT7lA2GxSYYKGcOwcM65PWelngOvWNEYfcqjbTBoHJAfgE
	 ihtw/XexeOxCuVYw84A9jhyTEQPurS/7XBDOZ40f2Vd+3bQi9LCF7909D32K3eXJY5FXT
	 wpF3JxrkliUtRTItkFzRU64dOKp4z/h4mJ6ImtENcnvdpMAa1LKBqnj9XsGP1bkEqTyYn
	 dh3Slrua8DjqCdhVBpodyxP9UZBiCMat9sTKZwlDr7vZtmpX6GUcPxxcdEBRPl25sSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875284;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=zq3zz5EXRvlA2SNHs3bL1VgkmvY2B1tHD6JFQlp3FAU=;
	b=JUFhK9hB0Mg+sEKi6mbcLcEEM+12jomf2nS3rjgDL3R6dFu1q5IzJhsvkqHAAKc7ujpy
	 z4Mjmd1co/Xn5e4m4qIdsOV74jSuz7W8qP31L8QTSA+sG9CLiGvoF+AmbIeU4IipEfCLa
	 8WaoH0fPAWbZ2X9l0A/SlxSwb568En6zxM8Vrc4AXUMPpD4dpE5Wek+2471gov9jvgKRC
	 fBRvOUz0hDMQhp/PsVpXKn8Qhke42bkDxpGXVPomP6LyApXpD8VvNJerLc8Dh++dacW2m
	 0O6NLtuC+IH6ScCFH3ZcBIqxydGXnPmAMMOIeK9HR6xFSovFX7C4o5wn1agGXbaVCzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="yn/alclW";
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4FC606AF38
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F4FC606AF38
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=yn/alclW
Received: from omf11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C755EA15D0;
	Mon, 21 Dec 2026 17:48:01 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf11.hostedemail.com (Postfix) with ESMTPA id 0C2A720029;
	Mon, 21 Dec 2026 17:47:59 +0000 (UTC)
Date: Mon, 21 Dec 2026 12:47:58 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Beau Belgrave
 <beaub@linux.microsoft.com>, Danish Khateeb <danishkhateeb03@gmail.com>,
 Jeff Barnes <jeffbarnes@linux.microsoft.com>
Subject: [GIT PULL] tracing user-events: Updates for v7.5
Message-ID: <20261221124758.6f7a8107@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 0C2A720029
X-Stat-Signature: cdgexufueqifq9t35ph5bm1nkxisiy6y
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/wfFGpTra+oQt21aEya5UQO6QQGgD89cc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=zq3zz5EXRvlA2SNHs3bL1VgkmvY2B1tHD6JFQlp3FAU=; b=yn/alclW3Rt9m5L/4nvMPXYsqsmc++NQIUv1iSRY+ZAxu/+CrPCdYFHsro52TPg9uyGFz8WdMiBBL96/jtCk8uS065hZm7s2A62v6d3p04k7JDJLrkTR0w3WED/x7auoliBbu/kgPEgeuu9YzkRN3km1Mc3/rgrVkDlMSTHaAmM=
X-HE-Tag: 1797875279-537202
X-HE-Meta: U2FsdGVkX1+ScXxYGUjc6Q7UbSnyGOPk0AaO300H4ckj0MkfmmnZ8Edqtkrb5l8/N7o6ZZ3wsqyQQIOiy0V8pwEZPtotbWbadT07JHbnSJ5hB20HT6U/SztASjrcIqWPAInjj0nFLcA4+2DysOr5xhNCT2DkviqfA4IWLh9PieqnjCPzIkYS9hnM/HF/LVQxGbc+V2OcPn0WSMPnMdBjyufJS3/nJKD+QS3A9bqkek8us+EyIwZK7iSFCWuRAF/KKi9U8UlAWnF8UD8Lc+2oMBoYA8axr2GWkdNiL3ZmIoE4gbaraDhAmvToHuc0LsDQ13Ius1Azhrt0EF8KkjnxTi2Yl0gyHOGV


Linus,

user-events updates for v7.5:

- Handle ioctls from 32-bit tasks

  Some user_events ioctls called from 32-bit tasks fail with -ENOTTY.
  Update the code to allow 32-bit tasks running on 64 bit machines
  to use these ioctls.

- Serialize duplicate enabler lookup with event removal

  There was a race between the registering an enabler and the deferred
  cleanup where, the registering holds the reg_mutex() and the cleanup
  holds the event_mutex. Have the registering take the event_mutex too.

- Share event state with existing threads

  Look for an already pulbished user_event_mm for the current->mm and
  attach the pre-existing thread to it. When a duplicate-enabler lookup
  runs for a task with no user_even_mm, look up the wrapper already
  associated with the current->mm and attach he task to it.

- Add selftests to test for regressions from existing threads


Please pull the latest trace-user-events-v7.5 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace-user-events-v7.5

Tag SHA1: 7257bf772635748d1fec0520d418e4c7ae378bc1
Head SHA1: 05013ed26d926b7950fd44d06d1e0431891069e5


Danish Khateeb (2):
      tracing/user_events: Handle ioctls from 32-bit tasks
      selftests/user_events: Fix pointer casts for 32-bit builds

Jeff Barnes (3):
      tracing/user_events: Serialize duplicate enabler lookup with event removal
      tracing/user_events: Share event state with existing threads
      selftests/user_events: Test registration from existing threads

----
 kernel/trace/trace_events_user.c                  |  88 ++++++++++++--
 tools/testing/selftests/user_events/abi_test.c    | 135 +++++++++++++++++++++-
 tools/testing/selftests/user_events/dyn_test.c    |   6 +-
 tools/testing/selftests/user_events/ftrace_test.c |  32 ++---
 tools/testing/selftests/user_events/perf_test.c   |  10 +-
 5 files changed, 232 insertions(+), 39 deletions(-)
---------------------------
