Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698421;
	b=Z302k+MOVQhTn2fVSdmnNx4iRejnBWlWJx7k6lEr04KCM7BmkY8DSR5BtkfA5CYfXCA9
	 tvjWJEao6whXoOt5Gez0UR1pdeBK9SbeSWtsXQiiqPVUKbWt8+mSJb4R5Quws9NjDhyy1
	 dDAymBCojjdfbbNDiWxor54s0c0+gyoX/Q2Zr9N4tO0kt+2siR6k4YEbvnOjIveuKbjkA
	 mG/01JhS62x4lXcmkTUTUBQsKE21jRpoWG28UwzK1opsS5m7uYn1F2WBQpUA+MHFNcbcy
	 6ZTHEzWCSmW+W9t4NXj/znmfql9+fbAb+qz3LBRB+1D6uIAX0aEyHQm6o1Uz08AAtfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uCRsxLFuotuYd8ZiNOPlvMafJ7ZJseywAeNr01CGkZg=;
	b=OnUnn9g81t1yhxbjdyIW3Y0NW9f+4H6mBvU9gFoteCHW9E5yY4xintLImjv83PLI+LFc
	 k6SBSIQXDxv96VGUft9jAVSggfEas9VjaKy9thJAe5PBsMQ3I1JfAOPmkQZuKNU3ViXkG
	 DZvR2mWY42+fwJe8qB6+8Y7BqeUu2wNO3o5091zon/EGkmD7z88jXrOtNAwRSrhYQMFbt
	 S8NHsVGrY+OfTBAHaxsWzRfsUM9UOLNeWN8SmRx44r8HSy5mx0RSUcpXTHIgdqrnKAy1e
	 ap8LnS5gw0s3UfqwrwIJMcQ5Md/D/Dg9rbwlFY85jriwshGRr6EBRDiEvZVdge3jP3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HenkkhvR;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C74606A68C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C74606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HenkkhvR
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso1271063a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698420; x=1798303220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCRsxLFuotuYd8ZiNOPlvMafJ7ZJseywAeNr01CGkZg=;
        b=HenkkhvRAWb6S/GsogKRHnPsxCrkWNGTb1KyfG1Yxxp6Gmhh6D8rHL8+iAY20i/41P
         1gZrJ4xeFo+hQE1AkLTE96jIvHHXhcVo02wkEMHpYR+sUSRKf+wc+kBHsyrvZgBFrKb9
         3SOsmyFQJAtrzvYzqe6sfmrslBZ1EnxaLTZazsh/kAFIQzPf8WjXXh7W+yoiGOgkVKAe
         7kOLA+SWzPFFM8uZztkUr8cAPJUE3R0IQ9fdqfAuOmdNcH0VshLMAo1yrDlAiv8zqDUq
         nKXGnkUGX5GBVnqKZRTeCn7OQfFwNssR8VJlDN74unhox6ppqhwt6hLCCn2je2xarDB4
         Xpww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698420; x=1798303220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uCRsxLFuotuYd8ZiNOPlvMafJ7ZJseywAeNr01CGkZg=;
        b=0SsbIOxdVUyhXL9W5wOApvYic5CRnu2qZWU1rvDLE2UgOJ2vrgcG8N0Ob85O2olbOP
         grO5vckPXiNxAwFsSJOXS0GrOISIgolfvrMCq2GQnf8/4MPJVtfcfN9cZqOvnSJXaTGq
         2cOvqZEY21vj8VvbGKrlOHLhgRCjwquZlgfaxg/m/zTSX7cVC+/2n1fRMpjo+3pFhy7E
         DY4U/oBXvdcTCF06u8nl60bYjW5Wi6HkoKFzy8zUCGjfLIiFjed1A8Ov0882Z5af2tPO
         2P6S1siAs/IU7/nGEfH8T8xG+L3JN+3EEZsG62+WL2qAvTYMiNs8EtLjUjUpcrSpM0Eq
         wGQA==
X-Forwarded-Encrypted: i=1; AL+hErEsG7oMYGU/VHb94u/QW/v4WKSg8CrctTpMeTN+j7pMj6xtO3u3Z5rgfywf+ap0+mIEGBQEUXLg4dPea8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6lrVy5IJN3T6JwYhB6lLYD3Zd7o8yAD0CTl4Tk6fsr5cY3O+7
	GoywcX2fj0nD74h1mEfzTdS3ASQhQ/fkmIwADvvNOyurVDJzmNUMKWzAr7cTbPJ1
X-Gm-Gg: AZFdTZd1VDpYuKt7icmqj7YatJQaLtv9U+RhmQYvVscUTPFgI47I1/FxuN2NJD/c3hI
	+ZCGVrxP22w8BoZdtkyOK7dLxzLe8AX7lI7+9E3s868TP0lK+sdaq7uLZV59OARcPpDzrbHP0Ac
	Xg9AUMgRF8TuVazMh1OlQJg76FC3etPA20VTj/9qSPts+QgUu40yQJD1vCmjeU13yXrHV5QnKQJ
	ScOPLnOM9a6bcl8mvLCj6uRz+602QT59v4PJFHWUBp13PjHQkg+5hvP8azhpvla+heCLPPEItXW
	hnSK+hRA3Og7DcgXz32wPDvwwsDq3LQHoUznQtoxWPCWNAcEJigWV3ocF65A0EkLcDHidK4FK+A
	gwNIFV+n9ieTAGw+5Pvt2fsoGYJ9wPc/q/1E42j9uRVi0zwFuRrlpMb84tfsmCKVc6DlfojyyyU
	sdFFpMxZLaQKj5ccdb+rIL7rfWWB9qRhkdrzluv7TT9XhEEJMLtUKVTAKegdlGLjhv11AefSSSX
	Qhr50dyF08kE2TlHwkmZFplp26qMsfrRLY6AXSe3GB820zIxXUOgUGNCmYJEZwEFC4XPt0xX3h9
	9QqtlfQa8uTKQeQ6CsTGxYjWC1Cje2Wm5FHfog5w6KVKlKBoobAdYoKXrcLsONm/6Kof0JO1hmA
	=
X-Received: by 2002:a05:6a21:ed01:b0:3fa:5900:6e46 with SMTP id adf61e73a8af0-42cd04d597emr2126040637.42.1797698420259;
        Sat, 19 Dec 2026 08:40:20 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm1918204a12.0.2026.12.19.08.40.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:19 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-afs@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/2] afs: avoid 16-bit wrap of op->nr_iterations in afs_select_fileserver()
Date: Sun, 20 Dec 2026 00:40:11 +0800
Message-ID: <b68ab7c556d29bab74086082ff6cd034ac007a8a.1797697006.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1797697006.git.zong.carry@gmail.com>
References: <cover.1797697006.git.zong.carry@gmail.com>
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

struct afs_operation stores nr_iterations as a 16-bit short initialized
to -1 and incremented on every call to afs_select_fileserver().  The
function tests (op->nr_iterations == 0) to detect the initial call and
jump directly to start:, which asserts ASSERTCMP(op->estate, ==, NULL).

When fileservers continuously reply VBUSY / VOFFLINE / VRESTARTING /
VSALVAGE, afs_select_fileserver() retries without an upper iteration
limit.  After 65,536 attempts op->nr_iterations wraps back to 0 while
op->estate is still non-NULL, skipping restart_from_beginning: and
hitting BUG() at start:.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, with
CONFIG_AF_RXRPC_IPV6=y) against a 13-server volume returning VBUSY:

  AFS: Assertion failed
  0xff11000105cb0a80 == 0x0 is false
  kernel BUG at fs/afs/rotate.c:491!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:afs_select_fileserver+0x2eba/0x7050
  Call Trace:
   afs_wait_for_operation+0x131/0xbd0
   afs_fetch_status+0x18a/0x3e0
   afs_validate+0x411/0xff0
   afs_d_revalidate+0x21c/0xea0

Detect the initial call by checking !op->server_list instead of
op->nr_iterations == 0, and widen op->nr_iterations (along with the
afs_rotate tracepoint field) to unsigned int.

Compile-tested on afs-fixes (d748d741920f) with KASAN and -Werror; the
fix itself was not runtime-tested.

Fixes: 075171fd22be ("afs: Use op->nr_iterations=-1 to indicate to begin fileserver iteration")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/afs/internal.h          | 2 +-
 fs/afs/rotate.c            | 2 +-
 include/trace/events/afs.h | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/afs/internal.h b/fs/afs/internal.h
index 330654ed16ec..e73607418fcd 100644
--- a/fs/afs/internal.h
+++ b/fs/afs/internal.h
@@ -942,7 +942,7 @@ struct afs_operation {
 	s32			call_abort_code; /* Abort code from single call */
 	short			call_error;	/* Error from single call */
 	short			server_index;	/* Current server */
-	short			nr_iterations;	/* Number of server iterations */
+	unsigned int		nr_iterations;	/* Number of server iterations */
 	signed char		addr_index;	/* Current address */
 	bool			call_responded;	/* T if the current address responded */
 
diff --git a/fs/afs/rotate.c b/fs/afs/rotate.c
index 490b433e4395..32c8fd1568c5 100644
--- a/fs/afs/rotate.c
+++ b/fs/afs/rotate.c
@@ -173,7 +173,7 @@ bool afs_select_fileserver(struct afs_operation *op)
 		return false;
 	}
 
-	if (op->nr_iterations == 0)
+	if (!op->server_list)
 		goto start;
 
 	WRITE_ONCE(op->estate->addresses->addrs[op->addr_index].last_error, error);
diff --git a/include/trace/events/afs.h b/include/trace/events/afs.h
index 1b3c48b5591d..d01245729612 100644
--- a/include/trace/events/afs.h
+++ b/include/trace/events/afs.h
@@ -1743,7 +1743,7 @@ TRACE_EVENT(afs_rotate,
 		    __field(unsigned int,		op)
 		    __field(unsigned int,		flags)
 		    __field(unsigned int,		extra)
-		    __field(unsigned short,		iteration)
+		    __field(unsigned int,		iteration)
 		    __field(short,			server_index)
 		    __field(short,			addr_index)
 		    __field(enum afs_rotate_trace,	reason)
-- 
2.49.0

