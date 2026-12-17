Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550865;
	b=BRK8D5dzBRkzB1WnPbpAGa9Rv9v00803bpsVctpEY/PJr6pI7mJeoRlRkcdWqy0+OOYE
	 abeZpgIWiHyHgIgsemTw8PuDttffUDMG6Ye86/X8StFY8TKJEwPV833+fIgdPytdTmkV1
	 uIHpzipmOcN5SUcrj48WGKID2+tdwVzQsf6rhmdFLET66fg+xQqXeIPNc6TPC1PNzX3D/
	 rKa2C9sHYsN6FuqjgqaG+Pzp/OKlFqPjZHx67foK6Nu8fhCLlxB6JuplLY0VnuuUzPrRR
	 EDFKMRU/QRLUspImYNbzQKpmaGeTO0qeLa6xhtQSVHdztTmqHzMWDlAgxezZKTIcaNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RmraRFsORPqBZdVGy6qOLVKBJCMkB+cX244nyrHTdtA=;
	b=zakl+yj0R/9JbaCKRLgw3EX8mvGJJ+OKWIl8q9mqMIPMWKACW6GAOFRZ3KE9wfRxsyFd
	 GOwI01IFj+mPHMjW8j6q11nhNjC6A+GTB/pri5TKIEzweVV7VoMCb2jADs34pOVnVrSwG
	 xqmPz+6MkmqOaCXKUtxRemKUA0cJVh6f9sag4Wbofo63thytrHeR1goRLKn7Vq8C1x5Rf
	 QNRr29bNUNr6Gv8xt/xe352Llu6xMSi+wH/YdWgWpqbzdXnotqX2MaadtHNL/heKsyF6i
	 jEqXQC0kKterBARXrLXoAPmoV6Jszon+ZdxTMn63ZfHk6GSRcYtu6li2CpoQY8LQDUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJ6kpQ98;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BAE606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BAE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJ6kpQ98
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so1673443c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797550864; x=1798155664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RmraRFsORPqBZdVGy6qOLVKBJCMkB+cX244nyrHTdtA=;
        b=nJ6kpQ98wFwRoXEhSvfr0UriOgbV6RhwDV9XR2UxRkWNujukgvg58mZefDAyJc8/IU
         PQunco/qcAxFWO6XQ3LaxuWj8zhB0ynSL3esuDk1eXSLVEtf7rFweCr8jykskKFCRDag
         YIRz0YByCr5feFutcrJq5J0G+HDtI3o+ZFj1sRKcI0kOsItyXMPVFksSqtPl59roqJ28
         nY4kpZTZ2z7zo++N5rEEK/9saBXOfooMRSOCvFc0/yZLl6NLgd31qYbxUacHPGvy+77g
         W7o7ptWJJpPV7siYG/2q+NL8R3AunnxfyG76KwMfoyekRNLEl8PI4uURNZAwqBFtUTEp
         3xeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550864; x=1798155664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RmraRFsORPqBZdVGy6qOLVKBJCMkB+cX244nyrHTdtA=;
        b=LLw7y2kcXnyl9FWP37maq61BtsumibqTEDreJFgOT7vxm827Kk7PxeiA5PSQPBA2/u
         VXyYPomNk6yu5+OOsQTSSnmuR+yx+QAGfVsjdAyfFDXz0QZhH/Xu10bKqHaZIxRFlWGk
         yYNUUW2kEJPItlnkaXggUr96Pq1gzrGLTiP7nhgyqItrkH4q6dWKcXh6009IujUTZRXd
         0YMGFekgfhAdjqGVu+0owQgPU6QFJbAN5rRbK6/KtIvHlyEE1rQaDvH9W4m7CNRlyT3A
         gZKz2xKsxM8qzbg8Q26XKJJslgsEW5lQcGEEM2PLf1UhTzAHIaJjekrwhtJRYsZQ9OpF
         OXiw==
X-Forwarded-Encrypted: i=1; AL+hErFgpQxdZ9eh3T3pP2M+Ymztx0SLqMjBJAjN/DL4A9tjVJexZNbTRTAvHfTqjdrIj1BZPLM7xDHzv633Ne8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqB5ukyYJrgeIgdpMNODfF5MtizuTB7+eEhHjrIYKS58qvWQhV
	2O78ZRoqnLOJkeZlsiV6c4Bf7SebeBcD2q99EFbeEFiLWGb5lpITvwyS
X-Gm-Gg: AZFdTZc6jIrC9HL5/A3IdAD3n7E/bBBfTo7fhPBfmraLEa1SAj/ghaEFtI9ZFdkSAIO
	ZDYQY5U2GSBff3gWAhX0QUXmJLR6r3BJVGwa20luBIYbuBbvyZP+m+H00okC/mT9ZaDewT/gGOY
	UdBP1gM7fLsOEcXdXpNspaNipZMUNJkrID5S3Xmu+lXX3zvu7/q6OkCqQwzt1tThaShOaNWbnkK
	Ka/UGRgKwRZtkhEE5Q7Af+AS/gBEBCcvnDVjlZh4ymOr6Pqx2BovpxfvdVQL4aPfruzUCqHtO6U
	+GXPbAXOTmxgzQr7lMRtSjG7rqFMQwYl35V0i6ljZmIHUV3K44SiJKm8Z8bE0SqJBhFC4DI0C/C
	JqMkWdiLb9WstK4FvJ06C2IugNFr2PW7Fhw84NiUSEKLnomlCAaGbamFXi/A8OQ4kLEg09wrimJ
	HNgIG04wBdwZ8/ac67kgHjmcCfzQHJB4Ve/GXcX9Ok096y3XYBv0oprdhVmQDQMniyXnWSUdUXb
	gRTKuxZoAsRIi7qycfqDygTEcyhIDtUJGwpDmkvOudwI9ZGMbsnIyTgAcUt3CeF9MBdtq+WMPn+
	9rf6pTV/lsLELjgLfwozKejtRGn1A+1GeZblEKMO4xMtimym+5Toa9LEzwAFkorxKF/fgDiDxhc
	ylPMNImksGrMZukh8apwbGFCJfNFt
X-Received: by 2002:a05:7300:a145:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38a725b3710mr4172747eec.14.1797550863719;
        Thu, 17 Dec 2026 15:41:03 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm5002586eec.29.2026.12.17.15.41.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:41:03 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Bernd Schubert <bernd@bsbernd.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luis Henriques <luis@igalia.com>,
	Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 1/2] fuse-uring: reject interrupt-bit replies to COMMIT_AND_FETCH
Date: Fri, 18 Dec 2026 07:40:48 +0800
Message-Id: <20261217234049.29580-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261217234049.29580-1-fanjingbo1@gmail.com>
References: <20261217234049.29580-1-fanjingbo1@gmail.com>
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

fuse_uring_commit_fetch() looks up the request by commit_id before
fuse_uring_commit() calls fuse_uring_out_header_has_err() on the
userspace-supplied struct fuse_out_header. For a reply with
oh->error == 0, fuse_uring_out_header_has_err() strips FUSE_INT_REQ_BIT
from oh->unique before comparing against req->in.h.unique, allowing an
otherwise matching ID with bit 0 set to hit
WARN_ON_ONCE(oh->unique & FUSE_INT_REQ_BIT) and still return 0. On a
connection with negotiated, active FUSE-over-io-uring, this lets the
daemon trigger a kernel warning (crashing hosts configured with
panic_on_warn=1) and have the malformed reply accepted if the output
payload is valid. For a nonzero reply ID, a valid negative error such as
-EAGAIN bypasses the comparison with req->in.h.unique and the
interrupt-bit warning, completing the request with the supplied error.

FUSE_IO_URING_CMD_COMMIT_AND_FETCH does not support interrupt replies.
Reject replies with FUSE_INT_REQ_BIT set before processing oh->error
with pr_warn_once() and return -EINVAL, remove the WARN_ON_ONCE(), and
compare oh->unique directly against req->in.h.unique. This completes the
selected FUSE request with -EINVAL while COMMIT_AND_FETCH continues
fetching the next request as usual. Also clean up two stale comments
that implied fuse_uring_out_header_has_err() stored req->out.h.error
directly (fuse_uring_req_end() does).

Fixes: c090c8abae4b ("fuse: Add io-uring sqe commit and fetch support")
Cc: stable@vger.kernel.org # needs adaptation for 6.18.y
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/fuse/dev_uring.c | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index 460776cd6..c3a0e9dc2 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -615,7 +615,7 @@ static void fuse_uring_prepare_cancel(struct io_uring_cmd *cmd, int issue_flags,
 }
 
 /*
- * Checks for errors and stores it into the request
+ * Checks for errors in the out header
  */
 static int fuse_uring_out_header_has_err(struct fuse_out_header *oh,
 					 struct fuse_req *req)
@@ -629,6 +629,11 @@ static int fuse_uring_out_header_has_err(struct fuse_out_header *oh,
 		goto err;
 	}
 
+	if (oh->unique & FUSE_INT_REQ_BIT) {
+		pr_warn_once("interrupt reply through fuse-io-uring not supported\n");
+		goto err;
+	}
+
 	if (oh->error <= -ERESTARTSYS || oh->error > 0)
 		goto err;
 
@@ -638,20 +643,12 @@ static int fuse_uring_out_header_has_err(struct fuse_out_header *oh,
 	}
 
 	err = -ENOENT;
-	if ((oh->unique & ~FUSE_INT_REQ_BIT) != req->in.h.unique) {
+	if (oh->unique != req->in.h.unique) {
 		pr_warn_ratelimited("unique mismatch, expected: %llu got %llu\n",
-				    req->in.h.unique,
-				    oh->unique & ~FUSE_INT_REQ_BIT);
+				    req->in.h.unique, oh->unique);
 		goto err;
 	}
 
-	/*
-	 * Is it an interrupt reply ID?
-	 * XXX: Not supported through fuse-io-uring yet, it should not even
-	 *      find the request - should not happen.
-	 */
-	WARN_ON_ONCE(oh->unique & FUSE_INT_REQ_BIT);
-
 	err = 0;
 err:
 	return err;
@@ -1168,10 +1165,8 @@ static void fuse_uring_commit(struct fuse_ring_ent *ent, struct fuse_req *req,
 	req->out.h = out_header;
 
 	err = fuse_uring_out_header_has_err(&req->out.h, req);
-	if (err) {
-		/* req->out.h.error already set */
+	if (err)
 		goto out;
-	}
 
 	err = fuse_uring_copy_from_ring(req, ent, issue_flags);
 out:
-- 
2.53.0

