Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195927;
	b=fMDLJq9XXmqvenNQOMhZKxpflykwO08U2CG+bRIgt235jioiONYlYqF/uE8TxmKjiVwT
	 KydmDwJAat9dPSErBcgfUZz/ZRYTX/6lhn1RBcmY9o5iznAUjAMsLcnDSAQ3nl4PZDihn
	 R2oqi3TgCXr74F7/vj6f6QackAHlVQ67zgX/8yzR2Jzv6JQ+DQpe6QDpZex1yG7/oTrzn
	 z9dt1zVYP+DmBklIu87zYi7VS0IEYdz/5cUbJq8eB8JuNbjlx3QVLdhMGgxrSIXzzGrYf
	 aCQTwob1WIAWQc1UP0K1zacwC0I7jWh6ADNxvBlrpwdtBtCAJfIS/bcTKhNYOO0Q5Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GpFyGsNUKiDgvRcafHgNURQDrz7Z9FX+zKC2iNz1V4k=;
	b=liwU35HV5482p2xAhRIEXt12qGyL9qSuUhaYBvWbXFomTvvMpZLeHPnxGZyJyfPwKDX5
	 xmbv1ENnogAbV2f48nX2zjgBEYz+KrXl68T7MgZ58T/KuBoCtu1mSne0KnW+/fJEiL2Cj
	 40Dp8VMm9r1SBIzyYdlsKoPqaQ9oZE1vuOv98T781EmnoexVX29BETXSKU8tZo9OhrmAW
	 3qJok0TbFoNYCWkRzYL6UMQt4m0FDGo4Ms/tijueIjX8vK4QcjhOy5afF73NWjU9xk9R4
	 OfIf5vW5iEfUlmfsanBqSwnjNI4Mmrbnje+k6X83LQmPgAOaZtU7vwxEPrXRarCp5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ygj4fQG8;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E38606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ygj4fQG8
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6142051b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1796195926; x=1796800726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GpFyGsNUKiDgvRcafHgNURQDrz7Z9FX+zKC2iNz1V4k=;
        b=Ygj4fQG8bRkSw8Oq9pRho6MLpB8q8QXsAPhNiNWR+m2q951vZPdQ3KtpXBL2UBXhak
         rn6huKUvbGA/8qsfe9uolQSWCO2Z3F+vBGPEbvBSN5RyXc50hNuan164GHCuYD+W2vdR
         RTluAuuKuRDs1sCRVmXkDdgyGx3ekldvNiLAE0C8vt3sqhYUg3l9E6+tf9wJoNkM7JRd
         CgBYPxNzLmV4L7NOTvO9gFIpkzBXLioJItF/hzbHoXHvc4uaFOePtIwVzHxxJEzZ/WfQ
         LMirnGJrIGZIRl7PrImo5/tV4JVnLkrMZZsThhQvyCvFA43a+vanb129eHoNKLQGe8zq
         gTQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195926; x=1796800726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GpFyGsNUKiDgvRcafHgNURQDrz7Z9FX+zKC2iNz1V4k=;
        b=jrHan+Ja+6pdHqCoweU8Qm75cdxoa73UECr9p/5+Bc3DPpSLKBGnw7UAtxDIYkPR7I
         2SyPUmIkDFfLCcmm7fcncqnauEfQrP8DluFMu9MDRUtU5U+CUKaFNCvzGH4gOZQXIsZu
         CvpQjLei8v8Lta1yNBnFnurvAxSX2PxrEXIAfGlcRXexXedgNNMrNIWFT3hrQPkY2kqo
         b/OOUT6uDzYq0b1YYHzlvSQIT/lYoo/z7Isz/WHaq7bN6uIgC5QHys7pEU6FRubDHBfR
         0MwIY0vOhS/fZ8whwqUFWR2tVGlst4x2oNKh44lHNpldZInxZEncwit4fmGgTFQemd14
         b6OA==
X-Forwarded-Encrypted: i=1; AL+hErFn1IMc/q0YYeSG6Mv3pQOhAEwuobUjSX3x7vOnsgITbEsl+e2VxLu2cQw55Hu1ETTlvILfblLzsQS1i3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pY6riyGjvU1G8dagSQfXvS76WJMMdz6vmb//l4ER68L108gVj
	Ex394Mbj5ZwYQsoFeyYaVG8vmKjCHg6qL3fB2ETmuhYvL8MFexpSzPhsas/Q1HzS8XA=
X-Gm-Gg: AZFdTZcg/NyqpMzBJC6Ae/bf3fgs5IOUM4YaydwwXcNBTGPlwy47ozFSe6QZfSKAngt
	5ykHhJvKTQ8fKjOYuUkT5M18GYYA2ugje8mEtev0bSmS2zjL0tX3sPmoL7YkVnQfsSZ35z5c7mh
	r2tIzjz5eOsRsa921zVuiCmJtBv/8xEiSFhj9NimjYJrjuEIUUM1ZDUvhNHvHSzQU4vTGe2Vxg8
	riLOlvO3ERInt+5BGcTuSXgu1OjDFa2AEatXlUmQfqdQZLa3TqvBc59xZdZcyf/DScKSBOJQ6xt
	gM4nPcaaN1O/eewJTy8x3PuwalFbHFDw33XzQk+YDn8f0aNz+TyjJddWv1GBm/p8aZJffQLULNO
	MH8RD2POCuCX0w3iQD4PUNQcESSUNxGXClQELs6LA1pJ3IEAJyiDk/7ss1zNXF+jB1vg9KP7aHW
	NzXMCbZmwUByDi0ACM/Bsw1l3Jk8NOqq4ZdCJBLPkP6mMEMS1rIunmxaRXNundojwXpUf/FPWU3
	EFFGfNAdDFm2/N6m2Sg/bmbzTadRREwtKVDaPcgYa56ZZ44a4gk4HgJT9bMPz3KWltM8aFi7ygA
	w8VnP3aa7P6U1Eh+lQAE5R2KNEyna/csneHnnFIlawTEKPHC5nP1c3923l7CjklVnpqbwmiP98d
	PYDTF
X-Received: by 2002:a05:6a00:90a8:b0:882:2195:5a6f with SMTP id d2e1a72fcca58-8c87ce3485cmr38992932b3a.43.1796195926506;
        Tue, 01 Dec 2026 23:18:46 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cf5bsm21300663b3a.52.2026.12.01.23.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:18:46 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	daniel@ffwll.ch,
	airlied@gmail.com,
	Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [PATCH v1 0/3] drm/panel-edp: Add edp panels used by mt8189 Chromebooks
Date: Wed,  2 Dec 2026 15:18:11 +0800
Message-Id: <20261202071814.2318525-1-zhouhaikun5@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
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

Add a few generic edp panels used by mt8189 chromebooks, For
BOE-NV122WU0-M40 the enable timing required 50ms and disable timing
required 100ms. For CMN-N122JCA-ENLC1 the enable timing required 80ms
and pre_unprepare timing 100ms. For CSW-MNC207QS3-2 the enable timing
required 50ms. For HKC-MB122DS01-1 the enable timing required 80ms.
For TMA-TM122VDXP01 the enable timing required 80ms and pre_unprepare
timing 100ms.

Haikun Zhou (3):
  drm/panel-edp: Support NV122WU0-M40 edp panel
  drm/panel-edp: Support N122JCA-ENLC1 and MNC207QS3-2 edp panel
  drm/panel-edp: Support MB122DS01-1 and TM122VDXP01 edp panel

 drivers/gpu/drm/panel/panel-edp.c | 5 +++++
 1 file changed, 5 insertions(+)

-- 
2.34.1

