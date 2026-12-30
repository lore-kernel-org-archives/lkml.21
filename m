Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659174;
	b=rgeTC+93SrMVSrzHbJ2Ix3aBd2AMekWN0J7PcA9h+8TfbTNysBZp4E/Wb+T4SuzJTyNZ
	 33SySw01n6RmRoas549hrYD0lZetMJrDefVyOOPz5wbrlRj+XQvW1jubVKqqHeFNB/W6H
	 AH4rhpGzSlloAMGpDMCh4YWhNKo39gG4mKmRfHnByNIv0u7RLjzzumFYRDuxhRCLMY/L4
	 3lftha4RmwuOyJd5OQQZrGUZ+GAX4q0Sve4fTI7HJvGrsK7YjkzfeXk27gLghu1OQqYNO
	 KfXDKBprOIY+x4Wa41oKFBAQWa7PgcAGG5MhQn1F1yQIopRDVaTMM10i8y6+5OX+jiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wfb6izGMEbb2J/Czr4DpUi1NAIFEBgnWC1rnaLKodL4=;
	b=0Q4qcxwt0Q8F5mrandnkWDPeevDqTf4f4tR9zMcZEgSBF6zzIgyXRvmgUJzOF/VuNSw3
	 epDC8hNJAnnqft1j/LKfHka5BNbjiYCSLxjRRGDdCxbdmhpthRZ/2juUpd0BZmFWRHiVx
	 FUAgx7Z+7Eb5dt+roh1+UWn0lWIPlaMSB7Q1cHAoh76MqOX4tzG4GQorRMGYnPhL4+H+T
	 uL6a+4eQIYIef4Ot0pSHx7j8gnbOubKZIBDrVTZr7FshOS5l/eIfG55KSoCWwL8Z80hH/
	 5wJk+hcwfNCUCNNc76O7bzKg4BBRcC4fT6tpHUDOMQCkjySLeosvn/VhPB53Kas4cQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCITCMy2;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256E6606A6A1
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 256E6606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCITCMy2
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f71bcc2762so41326835ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659173; x=1799263973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wfb6izGMEbb2J/Czr4DpUi1NAIFEBgnWC1rnaLKodL4=;
        b=bCITCMy2akgBWrZ6dRIyf03/2xNcS97sLi5njisU8SQgfNLN7sMb/XGeDKBFiu/Xyk
         fyp5gmH+18plQ50FNarYbWac7lmWMDIzOwy4ymmqpuQ/NccAtUuGOOQSoNB9V2h20SU6
         1iEAJuGdtu5CxlsSnxOhyFpplYAy5wUhvS3kf6OSxBNeVHcfc1jeUYtIW1CauJPtZv5y
         TbJfcEogU385GAsKB/oTTxMHdMcNwHSWzqvmXVtqp322fW9YDm765PxbatuaaDMsBk6t
         RROCWmzmsCDGHF/u5xCEe8ZHf1SbEuAfH7Pj2nse9hjIkKDv5ZGgYJ14YVobRvOXQbOE
         uUDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659173; x=1799263973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wfb6izGMEbb2J/Czr4DpUi1NAIFEBgnWC1rnaLKodL4=;
        b=IJCAN/LzgXwe9iO0FVE6L8AQn0qC2oSNPSQGB1GuGbV2NUEb/d371qVxzv2jyBcZm6
         vmGHLSw6V+PygkLbqMvcfSVgZlK6bkCMq2/d64ivj4asheZWN3rXaDdDmMW8C+OpFL/e
         Ubq9K8T3ICWW9oj8FyYavSJCiN4Z/pBQKgKrxNVUh9YOS3FezGlIyUw3ZryJ1llZqxsg
         IIQJKdsrXMAPoesVuPiw9aic5sYWMFwJbz3KJ/LZU+YLOJrI/0cisHr/sFJJusVrDi8W
         a5FRhUEPSmlO80hyP6Zqooqf5V2SThj7rACdJD8pHn5nyh49IRUssgCjl1h2Bn+TfJTw
         Cw0w==
X-Forwarded-Encrypted: i=1; AL+hErF/roBicQeUmUveWAqw8lOn9ZBbLbFsQklKVye7qCONywjCHYDI+/F8aHfU6CZ7qIWxSl/UpydurQEAs0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+ugO/pccfiDaDAflB2xM9u+QlEL5U2laLdjZ/ZBJ3QkHxcRPL
	1LXvrBj/77R1yI3ppwOnVwbvEfhruLmFiHu3nCf/ixoliK7vHm/YDsDLebpHvFOi
X-Gm-Gg: AZFdTZfyX7Gz7E0HpjrPsMW0fmy3KGYnmse6+tKsdDFXraKWcPzhxMCVtyynNwQ1jB8
	KlqXCkXw0kdqKnzHqPw190v1rf+UjrWDhxL+E8cXW0Gqdt7WOr3ujEqzeFVkZoObsfISS+4lODe
	+w64iXkNArd7KXhXYXH2X5/APNzWE29KEFJ/fwjcln8ic5nGHHO6HpUM+kW376GDEQ6a7Wzf9ot
	t+OpwSVaaBWcMBnNw/eYL9LpL1BvsmKtKZ7cpuQdSrlJB8DBks8+ETpJJHWBLUYV+8wptgdf28O
	DU+o8zsvrECoTjq2gqpQkgtzdwzk523aLFWkjD0fUPpd5GvB0dx9pbWOCG+PGZ6XxxYzWJPNZVq
	Et32fPbiVAFkM4LoPiNtBaFWpSoKL4Lr3/zZYko2csycBjPVVzAkwwkhmYledH7RZ6srTczBTYN
	qrX0Ei5EAxu6qfnAPCNyEk+SC62KjGjK3LSUZ3hxi8S1QjdjV5nK1N3PGfMm2En/ddrRop51gXZ
	LaRaaXcG/1GTttETXU7FAy5n02OPfnwdTBflC0Rs+nCfAu5DouhwrwroYGJcYWccZEtxtlCpvcB
	QJTGFSLMZDEfnAJDbzb5uiMFy+qFygUbbiBR94ZdmAfLGUqfmuw6IlguELMq89jZD/oqlMLFP2W
	mPBc=
X-Received: by 2002:a17:903:98d:b0:2f5:7f05:d4db with SMTP id d9443c01a7336-2f7723206d9mr220244135ad.30.1798659173467;
        Wed, 30 Dec 2026 11:32:53 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm221637325ad.39.2026.12.30.11.32.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:32:53 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/4] media: cx25840: Align CX23888 chroma by input
Date: Wed, 30 Dec 2026 13:32:21 -0600
Message-ID: <20261230193221.23758-5-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
References: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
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

On an HVR-1255 capturing NTSC-M over S-Video, I found that color
edges appeared about one luma sample to the left of the
corresponding brightness edges.

Changing register 0x41b from 0x1d to 0x01 brought the edges into
alignment. I subsequently found the same displacement on composite
and confirmed that changing this register alone corrected it.
Restoring 0x1d brought the displacement back.

Commit ee61cd9f1238
("[media] cx25840: more cx23888 register address changes")
removed an earlier write of 0x01008080 to register 0x418 for
non-DIF inputs. This also set byte 0x41b to 0x01, although other
register addresses changed in the same commit.

Use 0x01 for non-DIF, non-component inputs and retain 0x1d for
DIF and component inputs.

Initialization writes 0x1d to this byte before calling set_input().
Update only byte 0x41b in set_input() so that changing inputs
preserves the hue and saturation settings.

ChatGPT and Codex helped compare color edges and draft the code,
tests and changelog.

Signed-off-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
---
I tested 0x1d and 0x01 as complete byte values. The effect of
changing bits 4:2 individually is unknown.

Some boards also use the non-DIF path for baseband TV. I couldn't
test that configuration on the HVR-1255. Should those inputs retain
the existing setting?

 drivers/media/i2c/cx25840/cx25840-core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/i2c/cx25840/cx25840-core.c b/drivers/media/i2c/cx25840/cx25840-core.c
index 86c4d5cabb01..118fad02e576 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.c
+++ b/drivers/media/i2c/cx25840/cx25840-core.c
@@ -1537,6 +1537,11 @@ static int set_input(struct i2c_client *client,
 		cx25840_and_or(client, 0x401, ~0x6, is_composite ? 0 : 0x02);
 
 	if (is_cx2388x(state)) {
+		/* Keep the initial setting for DIF and component inputs. */
+		if (is_cx23888(state))
+			cx25840_write(client, 0x41b,
+				      is_dif || is_component ? 0x1d : 0x01);
+
 		/* Enable or disable the DIF for tuner use */
 		if (is_dif) {
 			cx25840_and_or(client, 0x102, ~0x80, 0x80);
