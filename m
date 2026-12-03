Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329281;
	b=GTw2SPXSi7NakA6m9xC/6YCkb/TLluOmW8tctdvqimE2bkVRoU2SN4J5LLn4M77lRzjU
	 mIc7nzxJAbAfJz019aGxGcmKNOy292nphRUNDAz6jAO08k6vv7rQ1BNsis9qurUERAE45
	 wlnm12A2cFGw73qEJryOXjsP1ylzhCR8hetxyr2D7IDR4e0e+kT7UtfLTUtFIBzaBSnVX
	 +5mmy6JDDDgwOVCtYXGxW4zAfuCqt99qD6kxCNbeFnz4lnLZWwUb+9N+61ilkxFuVUNom
	 vxTn+FNjxHwDbrXalYEtqK18m/ZX31GjLzzwRKb1JEgR14LkjxNbjLAYit9FZ5lEdhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329281;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=5xkkmPjTE2B8DHuTpaOBRenc3QQ5/MKMjYf96NTAffc=;
	b=xto11tKBxWSPkZTOPv4xah/rCUPG+7NVa3lsif1+Pwtzhcd5nUzl+ZQ/xcq+hxrAhiNQ
	 XPR+mDL8jSzj5KV3vNrU7p8GBRlbsCaF+9wj9dwBSBREpbb4gWkqolR7Wfd+FFTkpP4wy
	 kfkDEQUSKaC82j0z7rYHPbB4R/tIgnRX2YCa9WJE484w0VYyoFXQ8yPJ2xS6WVeNW0MaE
	 EKwzyQfceA+4m99iO+cTkF7uAAvNn7XuX+ek0MhiWAgEWTTaLx+1FGBJlzTo08Za/QFJy
	 fYNSp4ArDlgMp0O0XW1Y4lEkTXH3zP5FxpugJzzi9eW7Ie2O3+FCpTHo6CN0DikVigg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=robinmueller111@web.de header.a=rsa-sha256 header.s=s29768273 header.b=YaLUheBf;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28056606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28056606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=robinmueller111@web.de header.a=rsa-sha256 header.s=s29768273 header.b=YaLUheBf
DKIM2-Signature:  i=1; m=1; t=1796329278;
 mf=PHJvYmlubXVlbGxlcjExMUB3ZWIuZGU+;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:Kq7izkgwpYuAOlJNmTuuaOSUmwkx
   05BFpbDHb4qVNpIdF0y1jzoyUUTMoEVpROPIYwd7Sgmk7yo4LJWUK6ID4Iu5Df1QWwX/aNiNib4
   qx8YkNXIpBR6Zt8Buq7cW5TYk+W1Bl3I+u1SdvxNKQaGwAheaibMrgjTC+GsBcSTug/Ae0KzV+C
   XO4cE3nTsEKT5hBN8wgkXHgk9jhJNHbBS7fx/wfrgQLhqbrX4TVNQmYv2U48k/cqAnSJWWfSs6S
   IRdfN2B8d+IhyBgJvF292HWEIcCUW4M+t2t22j14mEq1daEK1sCKHg9iwctS2GT5Qe42INqQOfp
   uft2DN1ly7fk/w==;
Message-Instance:  m=1;
 h=sha256:
   Y2ceetWs9FKhh0q7H1KJPytWuwyiBDpXV8sgLg990VQ=:
   VvCg56ZTpRzIXz4b54PB4BHRosNL1CbzZrOabPwCgbM=,
  sha512:
   VW2+HRhSLBrnM48ZJlRmhCpDSiacmYVQDbaK7WiIi79LRPaU59nQtD8cDb4BTOYPueuhprDZ/Q/gSM0EpPyUQg==:
   T6ux5CG00ioR/WDSORjzwrr2/y/eIxv5bGI0ZhEj6fHhyuzM/07WHoAtmqITGVWW3IIqLRL41aKaP/Wy+XfpGQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796329264; x=1796934064; i=robinmueller111@web.de;
	bh=5xkkmPjTE2B8DHuTpaOBRenc3QQ5/MKMjYf96NTAffc=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=YaLUheBfo/xmTK59Yw4Qf62vwMojKOS56GSWdTzQFK5O9Yqlp1mTtvVAT+ttTwuE
	 2HhBkm0W4k2vaov2g/50TiITqwisVwA89bmTmUyfIq8UFJnxkiM41CrIFfkk8KkzF
	 QpXFwjxZQjjs3LWGS4RdxedgzeUj8LRJqkQxqIu2qew9dGgaI/DQpqBOSOEtdoc0S
	 E83thzsM0lZOKW6nwjyQQhibr3NYZaWrUYXzQv8lAEolRPfYOLTECwr9bSJaBVFt8
	 QULqCRDpOk5nSrHuxK4tnI7uMNp2KaTw3sIyuFCDI6rkkaZEpMsa9r6sI7H9vIekQ
	 lPYAS1l+8CYOyWsoiw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M91LW-1xWTTS0DWY-00Akmf; Thu, 03
 Dec 2026 21:21:04 +0100
From: =?UTF-8?q?Robin=20M=C3=BCller?= <robinmueller111@web.de>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Robin=20M=C3=BCller?= <robinmueller111@web.de>
Subject: [PATCH] sched/idle: Document stop_tick parameter
Date: Thu,  3 Dec 2026 21:20:58 +0100
Message-ID: <20261203202058.3350182-1-robinmueller111@web.de>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Boz5TYNi6H9qS9PNLKJgidxqG9+9tn60+z2GIH8pGv3tlcAXQVU
 1zW1p0ogxmBGSFAhshKzdTtZnDAaOHDcdFvz+bM1LMkiDYI5ngpwjAp+sxCq3A5TZYjN3d/
 ggVJv9YQ+jc5yB+LYLT8B5eFiDg7dt9Ac8UZYNIaJgr9D6LTZ20wIn3upL/rcwbH4PeaF4t
 sgiSobxfyp6wXN7zVHPhw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:VHqdNDqCsio=;aK6DarWGdckxYC6E6ENAgBNF0mm
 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

cpuidle_idle_call() gained the stop_tick parameter without adding it to
the kernel-doc comment. Document the parameter to fix the warning reported
by scripts/kernel-doc.

Signed-off-by: Robin M=C3=BCller <robinmueller111@web.de>
=2D--
 kernel/sched/idle.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
index 717d566b0..2bae924f3 100644
=2D-- a/kernel/sched/idle.c
+++ b/kernel/sched/idle.c
@@ -171,6 +171,7 @@ static void idle_call_stop_or_retain_tick(bool stop_ti=
ck)
=20
 /**
  * cpuidle_idle_call - the main idle function
+ * @stop_tick: whether to stop the scheduler tick before entering idle
  *
  * NOTE: no locks or semaphores should be used here
  *
=2D-=20
2.47.3

