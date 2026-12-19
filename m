Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698423;
	b=g8W8jYoCfTOf5mDgCYtdK/Cc7zLJZly0mAALGvbe5wkkabhFZUM338UAf3vIzBIpzPLz
	 qmnhPqheC+vUd61T+u97JzIHpD13b074ntj4NTsQXzTPswUEkYEqXeTr5Yr/hAaZtcqdf
	 f+izLlKinXDycGZfdC+aCu0Fr20uEUt76bZtLRg+zRkevWesSuI3a4f+wiWM49RWdER92
	 gp2/hLuLOnT5PhtND9MCGUZ1EE55eRWRQqfzX93jjmpJCanD3DJpGGmTpvxuNQj+XSjOV
	 JB0wZjaWT6kDmm4nrv06S4KV13idkdo/F+fyghMmlBK+9h6Iow/v/GqHdKb40Fw23xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hI6zR279gv03ss+I5IVfSJ5hQ6UfE4rFm8iVxyKh0f0=;
	b=G7qPf/L2AjzjtNLAPgandHccnFwOfc8r1xRa+maVSjvaw49hyjvsItHs9l6RwGj7Di1s
	 dNCEYCAgtQu9QAWdfFBuP4E3g4TTAWcBVXa3v9+x7oqhenwVhWgOhM9QPNXWe8YAaswqu
	 Iu1RW6jthZMr68O2mixSAEaDrUGwku99IqSLjCBGSjJfxpwGI9xEt5CPGOMIEaI9xBo4u
	 /xnOtyRZwfqMO9gf4xsHjjuHbLCXr0/DheJ+z9qYQoiSDhQj1Gd5e41tgEpMk6kXvdxfj
	 +cjbG4yAxDfcgJT+oUau3T61vVdpDbJwEaSVrGUJjEv1+Xsqcgo5TL9p4JrdGZ2UYDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTQorBlQ;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C05B606A69C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C05B606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTQorBlQ
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1249686a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698423; x=1798303223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI6zR279gv03ss+I5IVfSJ5hQ6UfE4rFm8iVxyKh0f0=;
        b=vTQorBlQIYsauo9UJCMX8Xyh2oxgGB7kAOoaw6Jrx54u0oH1sCcvqqc8A55nL4P9N0
         XTX9/FIj8sPYCYm/vzrmuK/kZzMCWePgJKkNVJRKI01zZqkikU0Qg2YNaQ3Xr3tdeuYm
         /d9V+WEkPTUnGfkjlwDRfJi4QY2c7qZwJvZZ6OTx8ZMcIXwrjO4pSmhvf3Zf151bIGxY
         cv2Wmj8xZZfpm7e2CLFrGTM30ODcihUZ6AZIFB9j//U5H7eCA44NEANbpbFgtSxsc6sH
         er7jRzEmIbwNIqwOomnAItVpTp34sVU76qZA+JpVObs8lVYIJhrlOE+EntG0uSoeTJAw
         95OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698423; x=1798303223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hI6zR279gv03ss+I5IVfSJ5hQ6UfE4rFm8iVxyKh0f0=;
        b=NgrO2h0x7i3v3r70+DToTk/BbKyA2p+D5nk2z6JTYDlwDdqBM/03SS41EsWYACtLWI
         xWiryYD6+qWoI35x0W6G0xYSW1LSjF1pdIGOtfbuLBUjN1qPwFy9z0SU3vdGyeCXsXFM
         XrQNItcfxH8Zha3Zrjsz48IylhLFEMZ4BlXlrCPV6A0WNpeDdLxeyrG+NgPHL6Lq2c5M
         NwnGUZ5X9hXqDnpF4NkG+/KMA9CixzOKggdPC3kz2BaJnqxwSlOW4gzbDAEHN/BoYQD2
         +8a87PORQGeswVf2VWIoav1YoOemZDBAkaiURupCAd6cTC2br1GvKfrY0v8TXAcYzGu5
         FLMA==
X-Forwarded-Encrypted: i=1; AL+hErHeli/c3epA3z8Iu23urajswxFQ3+AGDGnBVENR3IrLTEIxkVJs/mukVC4nOpOq7tzDvfq6stjIpUZxM5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcp5yIpz3VjzZkXFEIpUgES2MH7nFVCXv6iyTHo+H+UXZOK+Id
	IAB31m0pcIooBS6CAfoV3Dffyab/UQWlQZPqkJdvjIblPJe8wq2CN3mV
X-Gm-Gg: AZFdTZfdBQGHbd5PxqyVE4x6l1fVAWQofpk9u0TYXFgCqpQ7oRT369aV9WhhfyAEAkF
	hsvX9Z8i8idtAPGLn7DZVhcprvEjLUFxoz4Sm1BgULSAUceap5f0Ty9R4nEnPNrnvWAn57gUuVi
	Oi3xrXjEIsh8qxQaMW+4RDpli5KRnX4PPModFN3fFT2SkZHrktJwHYiNddqkz7YJQCdgzxMskO1
	kwLqzf1eScazNXfpNsL5V+8UJTpYwsz7ystGiIut2cO/ss85DGg4a3nvKi2BnEbGx+sNB6XL+1I
	vAnBWsfr0XOvzPwT9ks9rFmIor3Wi9oD27rTAq+fa3aHKjG4fk7VQQwKiclnoBOoTRpZWN1o8De
	/b0e/rt2xySYKkf0Uju2eo2wXwZyEivHMM6m3egJPEBXUVCyexj2A4h27lgXTgSayZXpz+JHEtM
	seQ+YcAaF0b8cWJdfrvup7Or49iGYc8M/vKoLrrSUrdvSa3mOcc9yXy63bJfnlf+CnaUo87NysA
	ODzMFR6XsYZWlxNs2uS6CSRUrZlvKw60eVBxQAVcCpnZmWC98LLEu7SvQsZZIUsheGzW8i40MD8
	5BnyyckwQMp3kcL4zqB2+XKiyRNG4UyjIB2cqXOv4xUCUObT77iJopC+kvQPVvN7eWKO8XZ2Oow
	=
X-Received: by 2002:a05:6372:45b3:b0:425:18ab:c430 with SMTP id adf61e73a8af0-42cb3a8eea0mr1895371637.10.1797698422899;
        Sat, 19 Dec 2026 08:40:22 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm1918204a12.0.2026.12.19.08.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:22 -0800 (PST)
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
Subject: [PATCH 2/2] afs: check afs_sleep_and_retry() return value in afs_select_fileserver()
Date: Sun, 20 Dec 2026 00:40:12 +0800
Message-ID: <2f43cad2a65d89993ec77a85c8a221fb4476735f.1797697006.git.zong.carry@gmail.com>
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

afs_sleep_and_retry() records -ERESTARTSYS and returns false when an
interruptible retry sleep is cut short by a signal.  One caller in
afs_select_fileserver() checks the return value and jumps to failed:,
but the other two callers (the RO-volume update retry after
afs_update_volume_state() returns 1, and the no_more_servers
AFS_OPERATION_VBUSY retry) discard the return value and jump straight
to restart_from_beginning:.

Although rxrpc normally rejects the subsequent call with -ERESTARTSYS
once a signal is pending, discarding the return value causes the
rotation loop to tear down server state, start another iteration, and
occasionally emit an extra RPC on the wire before aborting.

Check the return value of afs_sleep_and_retry() at both sites and jump
to failed: when it returns false, matching the existing third call
site.

Verified on v7.4-rc5+ (d14d00a5fea1, with CONFIG_AF_RXRPC_IPV6=y) by
sending SIGKILL during a VBUSY retry sleep; compile-tested on afs-fixes
(d748d741920f) with KASAN and -Werror.

Fixes: 495f2ae9e355 ("afs: Fix fileserver rotation")
Fixes: 453924de6212 ("afs: Overhaul invalidation handling to better support RO volumes")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/afs/rotate.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/afs/rotate.c b/fs/afs/rotate.c
index 32c8fd1568c5..012ab5fdf81b 100644
--- a/fs/afs/rotate.c
+++ b/fs/afs/rotate.c
@@ -197,7 +197,8 @@ bool afs_select_fileserver(struct afs_operation *op)
 		error = afs_update_volume_state(op);
 		if (error != 0) {
 			if (error == 1) {
-				afs_sleep_and_retry(op);
+				if (!afs_sleep_and_retry(op))
+					goto failed;
 				goto restart_from_beginning;
 			}
 			afs_op_set_error(op, error);
@@ -685,7 +686,8 @@ bool afs_select_fileserver(struct afs_operation *op)
 	 */
 	trace_afs_rotate(op, afs_rotate_trace_no_more_servers, 0);
 	if (op->flags & AFS_OPERATION_VBUSY) {
-		afs_sleep_and_retry(op);
+		if (!afs_sleep_and_retry(op))
+			goto failed;
 		op->flags &= ~AFS_OPERATION_VBUSY;
 		goto restart_from_beginning;
 	}
-- 
2.49.0

