Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749002;
	b=we8iO/E3bPqup/JA295haKe1uD5HYMwoHM8bbJMEWaYG079KzLLR2hYO5MGuE0gi7GiE
	 YY7VAiJmGzxVJSL69mvbWAdM2peRPDgfkMuOqgz6owb+2snjdJIsg39BUxliqOTgaYcnT
	 3ndUehetR24Ixx1a6I2LgELn5uVL7WTxJVKOVRwvXEn9HSFe8wu51Sbbo5NcZvHIWgKJJ
	 IEqvCose1FA2dOzuD5Qxngu2jcKskgfodmwH7pXu8TPJyiyjzLhE6wpYIMGoc26RkHdvi
	 3X1H/uiI7g0R9tLByW20TnVspzsOmX9vZpOnlpSl8IayqCi/22Ykavz6Z3na2Q0R4bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N86UAx19syVzxVJBA89MbRo9d/dTgUXyRz+GGmf2sQY=;
	b=jboJ4uF3ARkgyzAy364vUPShXsccTTPx9Bq3WIuIyMuLLApfBYwmKct4RY0HAVBjcpL1
	 ziOPDs8zy0gTjEupwLar5XPHLuweZJ03qYfCy+ODkInAH0EgJyXSwu1M4ICIlTauLQlin
	 N6Fv/x1v3/pV6ZfCNhU4qzdEi5jSxJuGfWuev26XYWRVwVEmXLLxWyYZ5EVMuh5KO10iy
	 UFGaakGwYuBFljPy8hVMfGxpAdH8qeXDNYh4Ky7vZuuBzqo/h+q7Rm7/nP3BCyEG6kbf5
	 gQKk0tDYbakSDpDarP0H3uxUQC28xRPlH746tCj8LWCFW16JqCFrPIBnCtURv5GCXJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3BTtF0L;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37240606A689
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37240606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3BTtF0L
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1c00498b978so4852654c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749001; x=1799353801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N86UAx19syVzxVJBA89MbRo9d/dTgUXyRz+GGmf2sQY=;
        b=a3BTtF0LBgi+p5JhtbzU+7eB75r+23iCeKywFZnUrZ3GQX9LpS1IxDTVn9O45E0siE
         Ha/01KHMwhbsV03f07yJK2ja4XqvGdp+MsY1y7zJM9G+Io/9bPNbrgPA6RsX4hgOJ9JA
         e17f3XboymDsWd0lNCyjVFAyjBY3HGO7dFovVRPXIUUBBEpqOafFrExrJwybnPjmNeul
         TvPSl6mKogXT84dM393YamwubTSlhajAUs65Ikij/6lsHEs4AYNljNbWGQFezjiA14hF
         qYvu6Zb1/587n+TgkQLOh4vRy5f2xc8sZPMCA871ZuCVzDHalKhu7wxAaOKLc0Q4Yvm7
         EMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749001; x=1799353801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N86UAx19syVzxVJBA89MbRo9d/dTgUXyRz+GGmf2sQY=;
        b=XLm5FtzqRLb7BshiE3yTb4J5QoDbln4AN5WlXeeQ3xADiHLGvuqDl/v1Ou10vQm+xc
         oYKNan4Jv4wFTa9URpGodrUqI1jEmPbgsgCd3z9zQmDVNp+Hj+NsFa5q70lHGWzYrErj
         XQDDIqh174JiAzF5y9+rrRqK52LvDzVulFLwioWONFZNpDwp2+X/sk6+NH3RbnuVHZey
         mCnq4Ltv2CvGdB9yUfu/svfvmZb1BzKqH8ARIX9r0pUfK0wbWCS6EKlHvJo0yOkEVF9l
         z/Rnvk6Io8b+1U6ZSrkcJnf73VJmpiMeNSBt3wLtEWWVjXlj0yDlbPupGU5mcUDImqxV
         8T1w==
X-Gm-Message-State: AB4q+uHfopt+LcoOfFTx9J6RO91zQDqKud/WMnDfePOm3IUkfBkVBhby
	ouyvc4UbDe3uRHFrHygHgTudESrSz/GbuvTQQY4EA6tfz64LvLjWac+sjh+bo+rjqdY=
X-Gm-Gg: AZFdTZdAcArzqjjYj/0RKH7CBLGzkLaA5X8QcDPcvc5D7FskWz4QWbHP7OyxdlNnHIT
	HOztmSmKeEfL+7HiR7XIIeNXVJ7xbZ0Eudoa1Wny27yTAceBwehRIZCqiqdl3/23KgMloHHOxVA
	MsVMCoa/XlPbxNqpxeTgzrBnfMVx5/EDfS73qjlx/iAlM5cTrd5OGM96bdfuyxtuQ2iBvoWZC84
	QR/kPupOU2/NXxfJSitkViaoO41ABxSzD+JDu56B9S7lRyUcntcfopj/ghgK4qfWBl1MNVeHgi9
	jLF8sRs8aCMWIjHsJQPW7ykSlHNLTQGSo4JAJjqaf6JnD/E5fu/yJWBPECGs3tXFhdY9ZeT1ozj
	z9H5CTZijDoHu8rxjbJfLFfP0CjHYBxnbv+h4pkAlFQS2l1bD8aeRQ5gZAFKhct+Jv++ghBxi+i
	0o4mepOda+UaRXTqGyCSipPScfn8dFrdv3wJpUA1nljvyJW2ZlNDv2JksIjHmeknOWgKyaPObAd
	DHxtLZFZsd2Otduknkt5xiXiwL13tiWa43Zuw6WgWvuA9iehhg4LRoZFwvT+F17hE2/lvWARWE1
	QJCj4oFuVGjMwxw6F69D36bSPcDLzF3x6lI=
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr27045653eec.1.1798749001186;
        Thu, 31 Dec 2026 12:30:01 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm73133058eec.27.2026.12.31.12.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:00 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tty: n_gsm: shut down timers before releasing DLCIs
Date: Fri,  1 Jan 2027 04:29:56 +0800
Message-ID: <20261231202956.3226757-1-0xbeac@gmail.com>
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

gsm_cleanup_mux() deletes gsm->kick_timer, t2_timer and ka_timer before
unregistering devices and releasing DLCIs, but it leaves each DLCI's t1
timer alive. A concurrent t1 callback can call gsm_dlci_open() and re-arm
ka_timer after the mux timer was deleted; gsm_mux is then freed while
that timer remains pending, causing a use-after-free when it fires.

Shut down the mux timers, shut down each DLCI's t1 timer before releasing
it, and reinitialize the mux timers when activating a mux again.

Fixes: 72206cc730b5 ("tty: n_gsm: add keep alive support")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/tty/n_gsm.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/n_gsm.c b/drivers/tty/n_gsm.c
index babd9df..8cdb241 100644
--- a/drivers/tty/n_gsm.c
+++ b/drivers/tty/n_gsm.c
@@ -3142,22 +3142,25 @@ static void gsm_cleanup_mux(struct gsm_mux *gsm, bool disc)
 		dlci->dead = true;
 	}
 
-	/* Finish outstanding timers, making sure they are done */
-	timer_delete_sync(&gsm->kick_timer);
-	timer_delete_sync(&gsm->t2_timer);
-	timer_delete_sync(&gsm->ka_timer);
-
-	/* Finish writing to ldisc */
-	flush_work(&gsm->tx_work);
+	/* Shut down mux timers; live DLCI timers must not re-arm them. */
+	timer_shutdown_sync(&gsm->kick_timer);
+	timer_shutdown_sync(&gsm->t2_timer);
+	timer_shutdown_sync(&gsm->ka_timer);
 
 	/* Free up any link layer users and finally the control channel */
 	if (gsm->has_devices) {
 		gsm_unregister_devices(gsm_tty_driver, gsm->num);
 		gsm->has_devices = false;
 	}
-	for (i = NUM_DLCI - 1; i >= 0; i--)
-		if (gsm->dlci[i])
+	for (i = NUM_DLCI - 1; i >= 0; i--) {
+		if (gsm->dlci[i]) {
+			timer_shutdown_sync(&gsm->dlci[i]->t1);
 			gsm_dlci_release(gsm->dlci[i]);
+		}
+	}
+
+	/* Finish writing to ldisc after all DLCI timers are quiet. */
+	flush_work(&gsm->tx_work);
 	mutex_unlock(&gsm->mutex);
 	/* Now wipe the queues */
 	tty_ldisc_flush(gsm->tty);
@@ -3194,6 +3197,10 @@ static int gsm_activate_mux(struct gsm_mux *gsm)
 	else
 		gsm->receive = gsm1_receive;
 
+	timer_setup(&gsm->kick_timer, gsm_kick_timer, 0);
+	timer_setup(&gsm->t2_timer, gsm_control_retransmit, 0);
+	timer_setup(&gsm->ka_timer, gsm_control_keep_alive, 0);
+
 	ret = gsm_register_devices(gsm_tty_driver, gsm->num);
 	if (ret)
 		return ret;
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

