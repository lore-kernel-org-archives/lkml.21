Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786021;
	b=5gfoiHZvhMbGkoO0yfvAz2WH4lw08EM7GxnGhoUZ5Ol5yc2nFXEssCSKX1yaHJzTjHMc
	 yRK0iGGwNBUpIIKHnbgEbWoV0dQk1zotulk+vVq4CbwUTIZ5z8+ZEihMI3jgm/nXznLL0
	 9/kbOikM20VWQ5FfaAGGnERQH+piJkmV9D4z19hiXVoa9M0XfkH46fOa2ac1T4L9gea16
	 UjPQUhM66aYtLM8f7R3MsmexzqPJX/XfB3aY+XkrEnYjdG9gxwkQDTvsUzjuOqtBBS7Pj
	 lCcsaUb26Bu7pDF/7vnGdjgN1t2TioPGJOr2NqWTlbvINsodNFH4qOLguK4wRh/s9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ELFdIb0MU5jnuhxZwvIv21oE6UmKfa30xHrDOSFYQmk=;
	b=ARBkqXMitss0i9ZwGSKGe5NiH7XAmees9sVUbTlsVnkS9ol1ppRT3EN0JBnaBMXdy2DT
	 UZaY/Uzh1GuK4AaK3FQiXhCATh2DvuSy46tuRO6kn4k9MzWhzLhwsrWaRRjQsftst/Iw8
	 sR3U7pInOTT1tPdToQEnvi0uUU7UhM0n/4GxTCV1kAsZ3fmEdB6MNS0VZFUcCAW01yNGO
	 LZ6tLfGFGc3FlGEZk0YNigoWg563l3eOMDr+P/rjbR1hxrqI9sU0s3R1BoaLZV7nWnYc9
	 cSeZc4jc+Vmouv45sxEIbPOTiKTZ99VNXmwYxQHNoSRcQvY83IBnrbKe02c+pfK9cmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GFH+zf/R";
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAE9606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCAE9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFH+zf/R
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8650c6922d4so1298447a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786020; x=1798390820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ELFdIb0MU5jnuhxZwvIv21oE6UmKfa30xHrDOSFYQmk=;
        b=GFH+zf/Rp9ISQUp6R7Qq7uOHkfT8W1VaTPUO7/f/trTzCHeJZxk9yIQem9fBkCFeTq
         qO92A+YKcImm7BI8vK67v1xU8qZJoCnalr7KCMSwKWNlqy8zQBqQAbrB9B+aSSxl64XD
         THsLyGtLesw6vL4YJaZ4JWS/TJz+zGZYJwQu28zzTXVPmVYRG25YUrDs9O2POO6DB3yX
         rkbRBugch7og1l7G0E1iJB3WTSzviVwltNz+ZMefnUaExOYuSYTY/XOl7a/It75IzFjl
         kZO8FicI9Foua5r+VDjHL6+IApKi0LgARABDmNOZyhX6lBiGhxFPuXDo04Z92eX+DiIh
         va1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786020; x=1798390820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ELFdIb0MU5jnuhxZwvIv21oE6UmKfa30xHrDOSFYQmk=;
        b=o8uirVVEMbZQXVg8TJhLKCbF0SrOYuwD2cxPGCWOSDlWs6lbja9F34+rVNbtYFfiFp
         RJTkVObWUQa9MKylXCm/H/SHDoaxdR7dQ4C7XcE8R9ltPSWrWH8KVPSVvHGqrX1RcUtK
         XZJsBDfOxBymQz8Cy+TNyicc+NqrxvyKfh7mJHrO2zKcpJukvtoGulgID/qohYn+1aS3
         uYkqb2L2/B89/pWCWb7gATlzzMJNzqrk9CJdbK6Zw4RsV0bG5m1exLQuIvloH6m92nRl
         f9GFkarlh6tfwU2JSuePmmg9iJZIN3QnRd0eHrsedRwqic41+WhPEIxDHWhQvuelrr2M
         SxTA==
X-Forwarded-Encrypted: i=1; AL+hErGg6xiYlk6dU7Qt/NC3xa84ltQjMPVEmQvQIE+hFsjGOboEWoEACtE/lkybFUq218suN13Vxo+rXuuwRyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe/NVM6EAMBAiqpnPKfVewY0V9NB2rC7YifSej1oNZi+Mfweca
	rTdqv68EzGMpm92u1DrAWLTOxxnm91xbvCRWLTqWO0qMy/x8mU724543
X-Gm-Gg: AZFdTZeoIzIMjiWG8K6i9txDhnPfhxfvHDdzlsU1uFJ6g05r4WknzbSH7wyUfjYIaFi
	iMWTZdo8F3kvDkvHpV3EASEOii3OvqHgdESUTWZszQORcMaF1g6sZpBPOMM9knp7c7gf3jZRcux
	eoOnyYps5xUqBRnv2JXKfbuqiZeMcMBjDSm3EhG/lfTQ0W0J6GK1yu/S0mxtntQhxX+3gkkqKjv
	nR05HDjxm9IeofRM3IhCz3X8gogHrG4NakKmGnb/zFFtASkhq/h8RCiMXIwzVpCScZcNwxzYECt
	UBrQB/8bhoPq3ZXqbV+JCIB2+mXwFbuPj3lWgAGO6OxXV4ipCKz8ipYhwgACE0hmkICO7+BM1XJ
	M4ex9znafVraioMGr4HP6fI2NllQIGE2TmLykUYb9bnxVSty/05rtVBgrS3diO9APAVztCEZ7zv
	bgsxZj8XflgKPyUskoR+oYQLayiSapJ6zkBfA/MSwKd4HXONdrGFNOH0xKpat2YQHCnMEhNBFFD
	HEzVnIzS/1jF9Zh4t6lKnKlKZaUowUBCyhESpk0t+C2cV/XpOyfRriU9MIMNdCm4+s7hX544UjN
	69oXywY90aZBM+5vXRovw09FkJrPXR8BmG8/2tbrjjnmZyzxEQrKSDcJdz7wYjhN2JlW3ot/e/P
	+obb6k0FGKLJbqGFfYwKkCyTz
X-Received: by 2002:a05:6830:230f:b0:862:c6cb:2e09 with SMTP id 46e09a7af769-8664e8c5286mr3300336a34.13.1797786019771;
        Sun, 20 Dec 2026 09:00:19 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665512736dsm3662751a34.22.2026.12.20.09.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:00:19 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Ketan Mukadam <ketan.mukadam@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Lee Duncan <lduncan@suse.com>,
	Mike Christie <michael.christie@oracle.com>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: be2iscsi: Fix unbalanced BH disable in beiscsi_eh_abort()
Date: Sun, 20 Dec 2026 17:00:13 +0000
Message-ID: <20261220170013.3834399-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

beiscsi_eh_abort() takes session->back_lock with spin_lock_bh(). When
iscsi_get_task() fails because the task is about to be freed, the retry
branch drops the lock with spin_unlock() instead of spin_unlock_bh()
and loops back to take it again.

Each pass through this branch leaves bottom halves disabled one more
time, so the SCSI error handler thread returns from the abort handler
with softirqs disabled and goes on to code that sleeps, such as
beiscsi_mgmt_invalidate_icds() or the next error handler step.

Use spin_unlock_bh() on the retry branch to match the spin_lock_bh().

This was found with an experimental script that looks for a lock
released with a call that does not match the one that took it. We wrote
it for a research project that turns review feedback on earlier kernel
patches into search rules. The hit was then checked by an AI code review
agent, and I confirmed it by reading the code.

I have no be2iscsi (Emulex OneConnect) hardware, so the path was
exercised in a QEMU guest on v7.4-rc7-58-gdb76e4b3b62c, by a test module
that calls beiscsi_eh_abort() for a command whose task has dropped its
last reference, and clears task->sc from a timer 100 us later, as the
freeing of the task would. The handler returns SUCCESS with bottom
halves disabled once per retry (17 times in this run), and a
might_sleep() right after it reports:

  BUG: sleeping function called from invalid context
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 77, name: insmod
  preempt_count: 2200, expected: 0

With this patch the softirq count is the same before and after the
call. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: e1c6a7ec1429 ("scsi: iscsi: Remove iscsi_get_task back_lock requirement")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/scsi/be2iscsi/be_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa8a5..fcc38d47b497 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -240,7 +240,7 @@ static int beiscsi_eh_abort(struct scsi_cmnd *sc)
 	}
 	/* get a task ref till FW processes the req for the ICD used */
 	if (!iscsi_get_task(abrt_task)) {
-		spin_unlock(&session->back_lock);
+		spin_unlock_bh(&session->back_lock);
 		/* We are just about to call iscsi_free_task so wait for it. */
 		udelay(5);
 		goto completion_check;

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

