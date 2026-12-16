Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413887;
	b=klDBI4tliG5Spm3LllIG6jMyhNhwLQ7qlEf9LxKWz16oxRzOwc/BEZ6lN2pqEVzJ30An
	 PMgHdpEyQpmFsM0uBfwZmnzH9KBiQ+bJ6u+D/L88k+JeflYHYhLpliuLAEMRkN5SmAbtR
	 X2G5QVhcTpLlmvKtwlusSXA3VzzKDn8iJ5NvGUCsAPoZONAl8vM3HVFYIkBTZJoAoEpaJ
	 6H6bwDBnp5Mm1WtAJ0Zzpp/EneZ+v1tC1pzRFDCCt4GtgmLNliHkkKpyLZFoQIHxJu2Km
	 PIabLBlMovxNrsZfGvFhHKv8w65/PcZkZNlPQmlalxtC5/K3qqiQUkYLq4QUsdes87A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u6X0LpHqILRHA148cksUbtFFumbSZUZRqaj1Alr6neU=;
	b=q1enXliSdK7jyrstm+dCcMKxtYYzUwwfCTE5GI3spk28dWBrQJ8YGx+SEcKHxhYpiPTn
	 Y7CYGq0spIxMMwspKus2/olTRJjBr+6JykfCI+ZuIKzQ0DEi0CN0vUQqSvB99PLtmfDW2
	 DVXDmbzvgUoxPzMoZkcuFx818x/KrwfktVwnjtgD41WePbeQH4E3bUPvv0/Umv4KSraVH
	 eSWiLDZlveT+ju2D4qW238p4drSmtwFnC4dNlnkMSp4kQAyQBZn90SoB1kklIKqMsimSC
	 pV1t2n+p4mo2R6Q/egaQIrHK6YoNorKlUvL6shquFuHXK2dsDRC/AUNAO25C9g+aa3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdQayGcB;
	arc=none smtp.remote-ip=74.125.225.75
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com [74.125.225.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FA8606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdQayGcB
Received: by mail-wr2-f11.google.com with SMTP id ffacd0b85a97d-4e8d996aaecso406088f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413885; x=1798018685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u6X0LpHqILRHA148cksUbtFFumbSZUZRqaj1Alr6neU=;
        b=UdQayGcBzZ+AVMGUmc5090iU140ip95IHAszg3WDV1AN7O/7I8aIvbyaNDeukOPd7W
         B3Jmfd4m5xT9j8z0fC7kkKr190TgMa5fEXhITMd9EjtiGdIJswjGt/gT6n8qWVPjBAhz
         YkIfvY/cYv4GyobYumfOTRomU7GQNGW62DvnOjKUIqVyGyfOQVnhqt02EtZUXUuQP8AL
         XaID2ovuO9ssWalDKu4Rms6AuZX56nlXC0cahbiWOVG/UcCA45QVkmWhd6Xgf8FzapYj
         +QQuu54V7JrO90Zomaqr63yNFbCvnI1ksMyNNmNVV8XUVdXtvoW05JdlMJcVBVSQHBSy
         P6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413885; x=1798018685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u6X0LpHqILRHA148cksUbtFFumbSZUZRqaj1Alr6neU=;
        b=rx4tFdNwg46HwharoWw4Qrk8u8s/1Xhq4KK2fXUoIHwGQmPEClFd9ypzc0ESU54/5w
         9dPxAGpolNNjRZ6G9u/ls3OeidDfIj+soGL5V6th4g7zMkrbvf9Yt3WWxijuDjTWplkp
         Hw2YQEwT44vKZCs9TKNM8tFGythGx8YdtuS5Zo9xNIVvQV1q2Un282nMOYB79oldmJX9
         X9dVisnEvO64ZMegRrkOhvhCKp/x1gwvh8ZzkY6ej3cupf8beL769EojkMxo0yRZpAlC
         G5Ee4O7UuP/e0dZZIvS0vzImfaASnPMV9PxkmRrKfIDYp32HgngBDsAKASrVpTvCCFaJ
         rR8w==
X-Forwarded-Encrypted: i=1; AL+hErHLq+aZMsXYl/1Fz9C7uAdyb/ckmQUHSWvl9lx5mQD4bDFakf+R+sycK+usD3bl0mTEG5Mh+mTa5OD1YoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHByJpuWMdHPlVVrrzff9GshAzZiWwBycTvGJlFxdbaldwlbbty
	gdaBM9KUZlNgJYZm7UNwdt6eAuF//uX0tz56MAP+tf6pBPn2OdKenf58
X-Gm-Gg: AZFdTZc0/6oIQfwEUPwrdkzVx+HqRl7cgvwNEzLLMmrAvK9f5ry85xahEprLgR3Fs8y
	aaGChPjkWPDyAxtcnHreegJKT5EzkqkhM5fqmoSL1AzsOUvyrMYgZAvRWibrKq2q7tAeyaI05/3
	x8mfsheuIaykmpii/rrzmAkPMdhp3ZRoM66fHXga6MET8kNi8bK/NISnkCbxF3tkfwFW8/I1eXv
	Yj4VrnvcycfgvfPWpiFFEwbDJ6sFNtUez9cbV7fPN8yluLOSYTn7bSqne8BQb6NmyMqwxy/FGeu
	Uba1qThB0b6K73uAXB4Xw9Pb6mE5IBODDIR24cgRhj6/QDKfU0ym/AoPyI0GcqWIsiJSdpgBTVW
	4XikISdbAmejSl/1M9sljNqruTZOVb4U80edXPxk+X5ZH2wyqb07I+EOiYqrSiTJj7A81Cjm/dv
	6KPZySpBkHU//5juE3C2W8u6kRxKarYPiTOvDWPfpcR45LBCcI/Fdv+Nym2JzdYZsWMcag91giS
	5iDXpCgHJl3o4KUjK0gmOeGlUaxJaeUygtVIpCrdadISum0XG7dF26bH9DPMqV1FGTTr7SFrF4R
	LARO1BRktoHfvcQv1ab9+jtZF65gSncmusQkBgLOeS4mdJogM7x70wl/Dn6UBeKFMQ==
X-Received: by 2002:a05:6000:2389:b0:4e8:34e2:b2d7 with SMTP id ffacd0b85a97d-4ea5bb7e2e6mr3864895f8f.20.1797413885216;
        Wed, 16 Dec 2026 01:38:05 -0800 (PST)
Received: from serhat-ubuntu.home ([151.250.47.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm4894554f8f.39.2026.12.16.01.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:38:04 -0800 (PST)
From: Serhat Kumral <serhatkumral1@gmail.com>
To: selvin.xavier@broadcom.com
Cc: jgg@ziepe.ca,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Serhat Kumral <serhatkumral1@gmail.com>
Subject: [PATCH rdma-next] RDMA/ocrdma: Destroy the EQ when request_irq() fails
Date: Wed, 16 Dec 2026 12:37:39 +0300
Message-ID: <20261216093740.33240-1-serhatkumral1@gmail.com>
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

In ocrdma_create_eqs(), if request_irq() fails for the i-th EQ, the
function jumps to done without incrementing dev->eq_cnt. Because
ocrdma_destroy_eqs() only cleans up EQs in the range 0 .. dev->eq_cnt - 1
before freeing dev->eq_tbl, the i-th EQ's DMA memory and hardware EQ
can be leaked.

Disarm the EQ doorbell and call _ocrdma_destroy_eq() for the i-th EQ on
the request_irq() error path before jumping to done, avoiding
free_irq() on an unrequested IRQ.

A custom Smatch checker reported this issue
by tracking create/destroy pairs on error paths.

Fixes: c88bd03ffccd ("RDMA/ocrdma: Fix to work with even a single MSI-X vector")
Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>
---
The checker code includes AI assistance.

 drivers/infiniband/hw/ocrdma/ocrdma_hw.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
index 35049d3497b1..7306a105fbf4 100644
--- a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
+++ b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
@@ -3101,8 +3101,11 @@ static int ocrdma_create_eqs(struct ocrdma_dev *dev)
 		status = request_irq(irq, ocrdma_irq_handler, flags,
 				     dev->eq_tbl[i].irq_name,
 				     &dev->eq_tbl[i]);
-		if (status)
+		if (status) {
+			ocrdma_ring_eq_db(dev, dev->eq_tbl[i].q.id, false, false, 0);
+			_ocrdma_destroy_eq(dev, &dev->eq_tbl[i]);
 			goto done;
+		}
 		dev->eq_cnt += 1;
 	}
 	/* one eq is sufficient for data path to work */
-- 
2.53.0

