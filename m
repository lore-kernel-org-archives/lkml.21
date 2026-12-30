Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627599;
	b=ajGq1EloU6SVFvzJd5VQzvDCtQW9UPuzi2HIu4OE4m5aTvBSTwHzMHaPF3g2Wl7A+6t9
	 2XUOgWE++p0msC0U18ZGoebDfOmEZZxwg33dWEpo3+wWrYdgrBRPYdFcnO29K3yNLunV4
	 U0PeVicq/wAYYnxGIO8QVcYJGVwtjee+TfNzqGWzTkx7uPiAEYWZDX69T7YPx50o/bd3q
	 2iBnJMoGFMK1P2TGozVaQpr+KfAqabPEUNBFSW9VZ4j9mWUSC6ecQIaWKfyAZ9N4q9PkR
	 78o2/hGRDPtOc03Q4yn6cKFWDr0SVubbookSqjTJVzQSles4Xf6JaxraDaTwy04wa9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=;
	b=QXMsY6A95YlRUAyOWf4i+05+fQftFDsPjF4y7qcdf2veXOPXDF1XN2DRF7DId4oyvVBz
	 09tb+hRbpA0v2+MCAPi6A4GsxHpGQ+WSdHkdprPWMznBSOildAtE9zo0brR69o/4hNHn9
	 dqSmU3kHIrYBb1zXhYNaMdPAsXD6jXlUyNONgGTfUsvSVpPMiS8ItGLNvDBIFzedaz77/
	 nOw+7uD6b1blpu9QQBvbwEsktSnnyonv99rHWjY38EC9ELVSD1uJoOD2UntDZOSa5HqUC
	 K8dJcj9+pK7I/t94mSqV3Cat6Iu7xffZcjSTWNFGSv3pDs55LnuGojA/IPMQLsMFOsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnT0YQI0;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C012606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C012606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnT0YQI0
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so13270280eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627598; x=1799232398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=;
        b=HnT0YQI0AjkDNv49sP+7EZTxM4EWLxqZbi+BfithIFUJ4bWmgAj7NguXiKC+/aMUU9
         w+tkn9YjtwM0EhTsla5/1BaNc22Cd/SX6+QPqT9RKpk5YTgGNJatPPST46EPF5z9SsDy
         UTob3GZhUlrUxYVyngddyOl6IYhjViSXoY8MTMzqCfd6mGHx+Skkb0aCHghf1rz9KWWv
         0TocfKGqp0cWIIYe+hA+pMKpiZ8NTmfiBMDs2w0wID7etARuXCoOFh6fN5Kew7cw1VQc
         pFoFMfwfffBYTheDQWELu0jIJKAydsRNBSNJRfGo3jeCywVYlzktXN64DKt+yDLVuldz
         WtBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627598; x=1799232398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gPDtZxjK/jiXPKnS4PvOlml/I3SPafLojWkjEuEeJI=;
        b=bICe5pni01KWC+h6B05T6ThZSILtrMziJhdMVQmGiEz6A/hb9kHVmdCUL+XC6ghzuM
         dAqyXcCloKrokw/+DF4TkJMXygRDyqkS8UFeMbYLXpJHUskdReOeoNHtrJ16AN810Jel
         WtgwS74c8WWiqR31z14yT9/POOuX64SFFx4j5vUNTeeQwSBIaFBgrazFxISdeHuAmups
         DjIM1qS0rnsrjoksVcLYZB74dGzCrRVwODvDYGx787eE1BzhWLYITNrjPCg3lA8G5mSl
         Q+O13bkPM3dRLpqDI9bnorBUzlSxKZiT0w6XD0g2s11YlekMn8tHSQr7iPS5AdnZWkL2
         jGsw==
X-Forwarded-Encrypted: i=1; AL+hErHTEjgoV5GuCEHQ9LxIBeQuJQ0XE4L5Kssp69EWgVqAhMtDWGrTX1g3YIWtXMMwpTqX3IcJZ+4S4Dopvr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPNZAvlCMhhtAA8laHoe6/3VkP/QRvkK35Qp1M3M7P3XcE5CsI
	7d0oxS63cifb/7w7osCl6bCNUM2/EoOpfTF+BpZw1IGSn7QDMcPsmcmc
X-Gm-Gg: AZFdTZeZSS70NFjr1o5T9psXE4/XVonU5G0of4KCXozO0AcpYvj5/Dkciv9q9ftlvML
	vZXzmehelBWAxMP0dwyW/QJENEQBUoX+ghSQcCnRFs9ESX6CRq0YErk1N6pADnh9CLrSubPvOh+
	PIAjNtuIUQKwAyHECvmaZ0j3W6FShPy/wpkpSb3iaXUWR5gLO3RFZfwJEGn07BHGrQUnn3H33Hn
	n4V6lrFUPrGEde/SZfuQvBkxQJLUKV6P8iDn14rl1nXyRbBp00OYzJrJ58K6qDOVjtQsHPg03yg
	bYY/AHbJjdNylM1xQTA+vqpwWdjIiIEwKXFAoYg5P5Hyk/wMuNOQbxvr4YgCfj95T1/IfUI/F38
	GZ2gYnFsbu+83152v2JMS0vqwS6fDOSfOF7c7FHLdcWxjxnhglHWCydob6Gt5u6HbXAecZNkoS1
	vhe0LU/EcnzvbteyXzzlz41p9nlH3pAC0rWJL4cWIEekAJPFXKK+BJxOnbfD8vmVbRxVPWzx0v4
	Al6/AKmmX8/TfQQKuInwr+wu4wekVI48IP5B1On//jwauBPBe2tvkFnOhqglbcrnqkFiBTFLfnA
	dfvv9cat1r17xTJcOCJS624Ur7f+vtpWTiWyFtED008aTRFYHLA/+8UVgaYlCV3NED4T2CyH6NZ
	HCvNKcTBlKBREPPSe
X-Received: by 2002:a05:7300:f692:b0:38a:808c:bc57 with SMTP id 5a478bee46e88-38b278e403cmr36392198eec.22.1798627597861;
        Wed, 30 Dec 2026 02:46:37 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:37 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media: rkvdec: vdpu383: Fix two cases of wrong H.264 output
Date: Wed, 30 Dec 2026 16:16:29 +0530
Message-ID: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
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

Two fixes for H.264 on the RK3576. Streams with a PPS id above 0 and
streams with 8x8 scaling lists come out wrong since the VDPU383 got
H.264 support.

Results on a PamirAI Lapis One, compared with software decoding:

                      none    1/2     2/2     both
PPS id 1              wrong   right   wrong   right
8x8 scaling lists     wrong   wrong   right   right
MPS_MW_A (JVT-AVC_V1) wrong   right   wrong   right

Tested on v7.4 with other decoder patches on top. Without those, all
H.264 is wrong on this board, also on next-20261221. That is a separate
problem.

I can send the first two clips if they help.

Utsav Balar (2):
  media: rkvdec: vdpu383: Write the H.264 parameters where they are read
  media: rkvdec: vdpu383: Reorder the 8x8 scaling lists of H.264

 .../rockchip/rkvdec/rkvdec-vdpu383-h264.c     | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0

