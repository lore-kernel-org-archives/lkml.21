Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720127;
	b=nKlyQGHmaNofZs3vwvFov/bfP5NX44Rij4eZLAbqK7egygQ2d4egNIrZ2JTAjIjgRvAT
	 UJkoBGsjf/UaXnLKVueD+HocqLwbkF+qamHftM6AKNp5Qs5FPF6CddExItYQ0Y1wusTsK
	 mbR93V/tF09USyrJ0Ro8omvkOcsiyHdJEdD2HXUZLAAm4AjV17FD5JxNiuc+ynoNfdBHN
	 2Z+MLHAjznlH7KVrDkR1tzgB/PW7If+oXm6pOoqOl+WKeCANq9D8IT2Alqfx9MJ9ufXe3
	 fkxS+C/57g29xBIO6IoGsMnr9s35H9oH0yNdE9JL9GxK1olyi10t//hJIFGOLqj1FDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
	b=rOMvz+lTAvqOPu71vS+OAvtFB31etepi5hgIDCWTGtLcr/dN1UYkW4lUw3OLx372ea4n
	 lw4wOTiUq7k3kK6f76O0TCPli/TXIO0+e9q4hL3k/+kzGpBxXsPG444pQkt2AcyruHSwU
	 PaMTept5jJ9ZIMGrit8YM3aP8bIx3laN3wwSD+dfvOYEeanNwXL+0I/p03JXrFi9jSucG
	 6OLCo9Xn27m/x6XLy/RXcfVZ/C4pwhLP5IKA7mCEDII6QU5B4qGz2OfAEUHsCscPVXGtO
	 ADV4nMart5QCpcJ0EbZfh1NQtr3IHp2eOB38uqu9rQPj+ckDrJkrTEC7vb/4vSKWrjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQZ0Me41;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001FC606A685
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001FC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQZ0Me41
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-5149d24348dso53372fac.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720126; x=1798324926; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=kQZ0Me413ubQd6IJoNQJivkw3FFNvmNjp5q5I5XUQpGRcfZ+FzXMtDV+EvUioU5WU/
         JfVBjimq1GJ7N8XGbAAMypEQi9Xvle/2VxfW+uK5PpPIBV+BR8XleIb90JcW44H2GkTM
         Qxuhk58fvu8Gdoa80rUKPf2VXqFC7Nm+87tMs4cDYN058gHY8ZH3dvK76WAwQ19Vx437
         HQo2uVJ0IwgSVXXBYUKGV2rGwL7h6Pkf0hZBGBPuJwdoc4HNYhiSu4Dtuoc+Grqwuccn
         2Renl26FycsQa5K6mdiVtlKHaRMbCRk6ob8at8Fcqti1vJYxbcDvp4SrmKXdMPsg+Swa
         wdUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720126; x=1798324926;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=cfGU4oHxFR13oSLynZspJZUpPFV0FS//VquHyaEeImis7OrAjVHVtGW6R1LLT1Wg9p
         lklZSrLli13yxS63/OlN3aGy1N7jINOrYXdR88kXvbFpNiz68FXT2Kkm4S5LaHZHZge4
         uurBhlF3nFs0ec/srd0eEzrLBNpMFJVvQas5aCbq4NOf00OUm/pDbh0+JK2F7d8roe5V
         C8g9ImJhXo9qmmi49Xfjfy0W333Nv/qo0HQPhKfChIGKtBjpqPYjdep8bEZWoTBoEAbk
         baDPrzlI/VAj6YudD+xRzn7HqDBCv2iVNmXSyQqQu5EJr1OC2LdW7Al11u6xQtF7RVzl
         24uA==
X-Forwarded-Encrypted: i=1; AL+hErFzLpYPnRywYo43+shIHzqrdqMDbBrga+p/xtO4ToWNybkp4RsxRDkV53QSkys/ChOuRqrIm6puVtQfUb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhnBfY39jI/LQLixter2FdW2rB517rGNgGnpWCcVw3++MDIVYC
	reyCTUvRHBFjwPmGb2G0WCHy4QSMu5MDXEjR051zAikSvGpXq9++U88g
X-Gm-Gg: AZFdTZdSp6LuHMGiaTNgU1rWImam+NvkBBhfBVGiSLL8n/OcjcjwBx4Tn4gbruCq2y3
	RbqmFuJM7JuGz1fFT+LSkhbj2/Ejb8a8U/ox5kIlaNAySUeUf7IcLWQWbRdhMZBddfnZqLVi6Em
	LY9Q3bSip4/k6Gw4sx11ls1oCBuVUQuqLY0QkylFaZeqW0zRQo8DhyGshEpkieSqUHEmifZ4/UT
	HoG/1XXm3c1z3cAbuh/oACUyt181wlpnt0y1T4g1dYzhAtMqQecGm2o3uWKxWBw2qeQoRFGo75n
	wB1N98gJAC23uTkypXpeUOR3XbqwISKD8KyjPhE9pR7Desrqm6zwamHKj1QZzAAQPgrrKhDXjsx
	BlSpk5vfwLFUUyJA4ZotwN7A05+kx2pq6cgFzw4E9zE3plB39VZ4HG/WWBFe4EHhLcKNO/PolD7
	XgFwqpv90twc3TkFJ1zof7xBwxpbRFLV2AHyl/skESUFXctPWzu68SRPvebOwvFc0CBOqHrI/p8
	8gLGmpAnKnU0fx/0hvYpZziwnDC9QwYBOFz1lqEhXNOL4O7IPzcnJVzzbrUwaFon5NIDk5S1seO
	KuEvfoix1/6PDpQ8tg3aGEh4wsQcvHV0qwhChWxTgp1t4NOWi2Cf3C/gClbgxxzr7icsgFyHaWc
	s+us6snDW9H14cMFitMK0X/cYBbjeFH2NjDmNzQyOGWOgZ/tNcChQbQ8Se7Kmraps1LR12bJsMg
	IW5m38UOu27m+y+RVyvqDlDGV+gqIlxNXX1A+of8EwizpsgtwlDP0ZIkiyUA0RXmJUDqb8j6Nf+
	iD/
X-Received: by 2002:a05:6871:c8cd:b0:475:e235:8fc with SMTP id 586e51a60fabf-5121b877bc6mr2074794fac.26.1797720125997;
        Sat, 19 Dec 2026 14:42:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:47 -0700
Subject: [PATCH v5 16/25] drm/ingenic: Unlock the pixel clock mutex only
 after preparation
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-16-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a change to the pixel clock's parent,
the Ingenic notifier can receive ABORT without receiving PRE. It then
unlocks clk_mutex even though it never acquired it, possibly while
an atomic commit holds it.

Reserve the change before locking the mutex and waiting for vblank.
Reject nested preparations and unlock only on a matching POST or
ABORT.

Fixes: 33700f6f7d9f ("drm/ingenic: Reset pixclock rate when parent clock rate changes")
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d..9eec6ad61d4c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -116,6 +116,7 @@ struct ingenic_drm {
 	struct mutex clk_mutex;
 	bool update_clk_rate;
 	struct notifier_block clock_nb;
+	struct clk_notifier_guard clk_guard;
 
 	struct drm_private_obj private_obj;
 };
@@ -218,13 +219,20 @@ static int ingenic_drm_update_pixclk(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&priv->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&priv->clk_mutex);
 		priv->update_clk_rate = true;
 		drm_crtc_wait_one_vblank(&priv->crtc);
 		return NOTIFY_OK;
-	default:
-		mutex_unlock(&priv->clk_mutex);
+	case POST_RATE_CHANGE:
+	case ABORT_RATE_CHANGE:
+		if (clk_notifier_complete(&priv->clk_guard, data))
+			mutex_unlock(&priv->clk_mutex);
 		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
 }
 

-- 
2.53.0

