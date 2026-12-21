Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871095;
	b=CFBJ2A4riP/twIttkxFzJHa/o1F5oIeCJYKj57FCSsEpVJfPzWJsPoLAuskOiCQWgsiF
	 iFWid6ps0FWsbQVnRb14cA+ydv0isW9M+HfD/WfDxTwrMBovs67MleneLyhKllhSyExLz
	 2g4l5ja4cPwgzq8T/S3FL9l0lNKDpVJ8E8M0E87UjDazFakb8MZJ5wNH4OMg36aFRf3sF
	 M17Obd1YtmkyXvtrUMuPxTCwYD5vv9ttqy3WjBGZaHNCobBrRsUdJEoEBR6WlsIgg0u6j
	 wNNrn1VgGmbCXSfHn/UjSi80V4BndnexTOBBkjEDBzc0Lm821ALqOTRqndr8fr6ZPWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871095;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=lo6lTO4szT39qqJz9ve0AjL9CqCMSsmE905wGR3rLU8=;
	b=o/cBVhc2xhwzYkEk+nLeYhVgdRja641AFRuPZB6ERECbiMqX1SfSiBr1ZAztAKIWD6z6
	 hpMDtk5quj9o9KTQ3aI/HA/8IFvkq9lJueigOxDv/lVxx16FvG7HwZXyyQ55plsGatson
	 i7VSbFUzJWcFDAqhWRWOkUSIW20gmMzM+SPuLtMNsPNbd8oB16wl84YgyyZb2//kMPv6L
	 9ruXxLoOF6uYSnXWP13OUK4ISDDY+C0SMmj3O6AcFCkM1tzcJT8SgxwlrAY5BVg7cdAs5
	 YbkFW+Vjqnai1XUj5jLl5RU+G+ZqIuI4dG+iMVY5Lrfd4CYsi3pmNPKKUA+mMGM23/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=igu0N6KM;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FD5606A857
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FD5606A857
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=igu0N6KM
Received: from omf11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4384B815FD;
	Mon, 21 Dec 2026 16:38:13 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf11.hostedemail.com (Postfix) with ESMTPA id 78E9720029;
	Mon, 21 Dec 2026 16:38:11 +0000 (UTC)
Date: Mon, 21 Dec 2026 11:38:10 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Anubhav Shelat <ashelat@redhat.com>, Youling Tang <youling.tang@linux.dev>
Subject: [GIT PULL] eventfs: Updates for v7.5
Message-ID: <20261221113810.4cdac8dd@gandalf.local.home>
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
X-Stat-Signature: beexwecep9rjms483m5qg7s317mh6tab
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 78E9720029
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+Qt2oSj5efGG4RGSqSe8+qdNNDW9dNbYA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=lo6lTO4szT39qqJz9ve0AjL9CqCMSsmE905wGR3rLU8=; b=igu0N6KM6Dmauv5gLWhrL0lOWXS3dtmoLCMT3JU5kjSjmrQXtSxjlBTy1c+wnwp5UVR3BohmeFF5NDDkdzYjCRWYilzngD2t+fO4FxpMdgQ5POq0cSbWQ192S1I6WqkhM41u1syldkWAxDtLdb9hYYFDmkBeTH+8JtjFhY9cFwo=
X-HE-Tag: 1797871091-915702
X-HE-Meta: U2FsdGVkX1/OyF2owCAdxBnp3uVgEZNqrDEM6Fhv4j6fwKZZSM0pzi9KBP4ucXJa9JllFEx/utCJXR/cvtGweGiQGveQtVAPFdZsxusbU2OOAOiowEtWY3VtBjS3erXwG4D0fsI2iQvX+lPQZvnpYwlReeipvmxW5A+xyvUW9ludET/kvAeS4UyISUTgYzMWzji/9RzSLSzGOQH2wufVCB6cfbRhPsOYFxsNNEKhVH//gY0wAyZ5xbA5dtCtNKxV09H4V0AqI4zJc/UZ+fiQ44by4AnVMCLvJx/Kr/hX5PnOTztHqIO0MqE47ll8DvsIdpIUnKTe0osklZNDKnC61Mi2JmrTgbeB


Linus,

[
  Note, this has a slight conflict with an upstream fix in the function
  event_create_dir(). The order I prefer for the two elements in the
  structure is:
              .read_only      = true,
              .release        = event_release,
]

eventfs updates for v7.5

- Add eventfs mount for read only event files

  User space tooling like perf needs to know how to parse the binary
  events in its buffer. It does so by looking at the format files in
  /sys/kernel/tracing/events/. But this directory is by default only
  readable by root. This requires either updating the permissions of the
  tracefs directory (which also can give a lot more power to those that
  have access to it) or making the user of perf have admin rights.
  Either way is a security issue.

  A new mount type called eventfs is created and a directory under
  /sys/kernel/events which by default is readable by everyone. The only
  files that exist in this directory are read only format files for the
  events, perf ids for the events and BTF ids. None of it gives away KASLR
  or other secret information.

  Now perf and other tracing code can use this directory to read the
  formats of events without having to have access to tracefs.

- Some documentation fixes


Please pull the latest eventfs-v7.5 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
eventfs-v7.5

Tag SHA1: 5be8b9a6e1de52fb8bd666d170aee1237b01b9f9
Head SHA1: b6c62c58070a5753effc31e813b19959a095470a


Anubhav Shelat (1):
      tracefs: Add read-only eventfs filesystem at /sys/kernel/events

Steven Rostedt (1):
      eventfs: Add kernel doc to eventfs_root_lookup_ro()

Youling Tang (1):
      tracefs: Fix typo in a comment of eventfs_entry kerneldoc

----
 fs/tracefs/event_inode.c    | 277 +++++++++++++++++++++++++++++++++++++++-----
 fs/tracefs/inode.c          |  31 ++++-
 fs/tracefs/internal.h       |   7 ++
 include/linux/tracefs.h     |   7 +-
 include/uapi/linux/magic.h  |   1 +
 kernel/trace/trace_events.c |  17 +++
 6 files changed, 304 insertions(+), 36 deletions(-)
---------------------------
