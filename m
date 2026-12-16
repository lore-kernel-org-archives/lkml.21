Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434345;
	b=WwSXjA/D9ORDtMnqzTca64lRJSTrQKth4g4nSTFC2T0poyUhxo2de+K1uGZ3SJj77Zvy
	 gZdUCmwVlDdGdBXe39cvbakOYct5VOmgKQ2DfMaWxseLD+lBS+n5jF3OKeSm+wTZNU3Rn
	 MhBtQnV9JFg19lFp7sdZvLt9SJBnvAUBZMp9MNuf0w0CYGdY9QbjZEjDItMcMvTkTzqs4
	 H4Nxq+LqbOJPNnY+uDtL+jtbbnOnyRPOqQiSB3wQmwW4ndYkoTIQh78C7r84NtL6X0HEH
	 7xmjTdzNUJ7Jnak4PD1D9UzAlAmJ9MNQnyoZ6HrAu8VHRShxxdgl4L29U2kv6QOKDXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4xYeS8GOVpYMQikkDss+vaRMahLvc+R+0dhkR6pnHc8=;
	b=XCmv9nYXrwUHM6WQt1QtifAyATV+dV0IFvlh9z1x/0RCnTs4sG7BqrzVnWZwifyZCQTi
	 2b/sJ2lvG00GLi+gRYEG71paOkb6bMypDCrLS6lnzCWqQoNb83jqtUjg7HPI3OTguIfzC
	 K8e6Z5ObwPXGrZMNs5b+Rwx7acY7Opqqy3NdwZrD/lDqyUoi9Cp3Y+ae+N4iIBZ8q8eAO
	 J9xVh/Qy1kZpOAlUsG0e5MnlJVpvE1w9Flm6Rlojj5XAQbQi1cV5bKloZ1XrX9AUBiZjc
	 DYX7LmPOiazVXc4CxESDADQ7wQiUawTinGm+AtkgujrWQB204GCTLVWU07/IH9vt2Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i4zajFSJ;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F58606A32F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F58606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i4zajFSJ
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f2049ea7aso140976985a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434344; x=1798039144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4xYeS8GOVpYMQikkDss+vaRMahLvc+R+0dhkR6pnHc8=;
        b=i4zajFSJO2PQlmHEJm7CVgdZXz1K/0EofM02Y1twtPiKnpuE8CQYfR8P6PTaqJIqBT
         mNM+dJDSPYquZUwFpRczycwmSB8BTYwvU64VMpVgZNmjgaVEm6DYpUkBJjPRE3tAUkBw
         GeQ1wuLNrYxnpI1cpsSYS4qWrruTw6PZMOnfA7ZyCZdkTu301M4nb9/jwfDxa3VRediL
         ngsfk35pIkOtrygdeIjE07bDeRysn2dU3pviTGyqLV4yfvv6sNzlB4DJMoPSjyiFjOAv
         0yuB7QE4ovh2I+elqPCiFUqpThgBYyPM9g/YhxUUoaAtJvBH8nRze0hV0/RyT4y+N/A9
         Qcdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434344; x=1798039144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xYeS8GOVpYMQikkDss+vaRMahLvc+R+0dhkR6pnHc8=;
        b=ZwY+XYLzg1TtTQMc4+VI+H4l31ADUYzgWdJxrTu+NnhFtqgehYeuhO5vnljDK79Chh
         sWbr35v0KY5G6PF6lBsLAc85a2OS1g2UR5C32tvk8DfU7CFFsIaXqVIKUvS/+VtxSYv9
         VEYRISe/IRdqmD0LM+Vpc4HT95gSpbycK9sYDKxxRIyWJFIwU8/uBVnHD37se5CIcsls
         9Wd1Xe0ZlUDzW6mztbK0zs6CT8A5JQqrP0E5MHS2pabedriINu2gb+VCZJ9VWXqXaAy+
         fxzI2J6NkVQ+VFBVp66ZKiP3DYZJ+iUj9AV8e2lneDG8y50bVK9G0VaU48mU4C2CiRYy
         ENIg==
X-Forwarded-Encrypted: i=1; AL+hErH5Zzw3TCPpOF52X3CmI/6VTTndBskMKcW/ELExuZSWWuhB0FpeDfi4PUA7CglI7p+aUUr3hVJ+yNnkLjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQQ7vTp0o7SJAqFOcEz3Vfak+VMfMwq1DRAsgeMoN9VmWQDYlA
	5Rk7XkRlT6xTx8Oc/z3GjDByMvAKxg9KGKKAlTlMB6W2ZqBeTgBNXG1rfwC3i4CLFbTmA5I3Rpa
	rf7/d3KI=
X-Gm-Gg: AZFdTZenEgyyuVzlljSKHLS0VHubB9rBzUSi0iyiemxGi/+SIY5bLoh+1jtDY4k2wYz
	8NXz2mWHc3/McEVF7chzCrD+Mtbya6m1ZMog0lgJ3r+g/nUO0hHZAD67GknEqZNHpz2ZfA4DQ8g
	mBuTrObL9f1QxFplo9sTrd85JJoIVUkIcpTcJUdge+uwzTCbAe2cUJn2KWka5CtHglCWWkVHUvg
	+iwRyOP++zV+JCrEpwx9EN0dM4y+1AklJNHYNR/RtoZ1mzOiZ7z3dAW9lczmdCZN3sDxWKAl7ZI
	t1f4OxfTJxR06P0YjoKmV9qW7Jnol8Q868NnpnZskTOx7d9i6ab1LjjXlS9L0hbK9S8iWLwtQu5
	i1H8tEFjx36Zy1If4t16q5YezvKIK+Kk5tkvioupD+tJJc9F+Mb+TMC+jAqu8V2yzg/epFUNBrt
	mrQUZbRIO15pCCeePT5Xcu/Qsz/OtnTowT2yWJ8KBTAEtUnhGlbjF76krfMBvBElbDJ6jHOgbw5
	sm9C2LRWDrrtO0Aw/ugt+a6r0WdEc4/wcinyOVLdP/3hX6xbSSfadMNtrYRn0s4vKhwzdt0iDrh
	+HmZPe373Q2ggD/kh35LK+uiZO/8W6dCeWRUpXn/3X58sOZR57CqYIPXYSD2kkI22cTuQdkFCrZ
	zlqG0QcbhKs/6Aj0FZoQDug==
X-Received: by 2002:a05:620a:f0f:b0:949:7bb1:ac62 with SMTP id af79cd13be357-94d7fb6462amr464715685a.25.1797434344294;
        Wed, 16 Dec 2026 07:19:04 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94df6075427sm87976685a.17.2026.12.16.07.19.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:03 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSD: Reject netlink export replies without anonymous IDs
Date: Wed, 16 Dec 2026 10:19:03 -0500
Message-ID: <20261216151903.84009-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

nfsd_nl_parse_one_export() accepts a positive svc_export reply that has
no ANON_UID or ANON_GID attribute and leaves both IDs at 0, so an
all_squash export gets anonuid=0 and anongid=0. Return -EINVAL if either
attribute is missing, as the procfs svc_export_parse() path already
does.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Opus 5.5; I reviewed
both of them.

Fixes: 912fc994b920 ("nfsd: add netlink upcall for the svc_export cache")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523 (arm64 QEMU, KASAN): a reply with flags
0x242e and no IDs was accepted before the fix, -EINVAL after.

A reproducer is available on request.

 fs/nfsd/export.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/nfsd/export.c b/fs/nfsd/export.c
index d952fdde7314..ada43d1e74c2 100644
--- a/fs/nfsd/export.c
+++ b/fs/nfsd/export.c
@@ -1060,6 +1060,11 @@ static int nfsd_nl_parse_one_export(struct cache_detail *cd,
 		/* flags */
 		if (tb[NFSD_A_SVC_EXPORT_FLAGS])
 			exp.ex_flags = nla_get_u32(tb[NFSD_A_SVC_EXPORT_FLAGS]);
+		if (!tb[NFSD_A_SVC_EXPORT_ANON_UID] ||
+		    !tb[NFSD_A_SVC_EXPORT_ANON_GID]) {
+			err = -EINVAL;
+			goto out_path;
+		}
 
 		/* anon uid */
 		if (tb[NFSD_A_SVC_EXPORT_ANON_UID]) {
