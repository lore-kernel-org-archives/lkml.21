Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252861;
	b=HELkEAYzTJnp5fJnODgZlBe6XuIHPe6m3/9sRJ8figzsFK62s/CaySuWuyh+9oNF92G6
	 HrR0SRM/DvzdNpNVDztqRb0+vl0Xgw8kZvL7F39TAi1r3pFy2nLGyL0hIPWfiY0Agesvi
	 1N3JTWiI59PjB9eUxQxBA3/sw+cmg6CDmfLDex1s+3+pkuDQrVu5wYw1KXqjbH1FImh7R
	 na9DH0WcPR4r/irw9dwEzHkoMpgnyB1sH9zKlGvs2tZuscKw4lFgA4pXd+QWUKtIdkN1r
	 CzlXDwMF6EBL1Jr4BNFLfaMYTVcXumPPK5rroLpWRpb+x4hCqMfYxu3Z/fwSpfB9KmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
	b=L275oIWPzen/H8MJ6LatGPHdL0tiAtu5+6q2W8HlBFIeGaxXuFSMBSlpfDxN2y0KoblY
	 qiUxWkwp5aBZ+VC29z1vFtCE7YcdvkpNk5uOpB+/hDgFsRnEQ8/IGlFVygCY1blBA63B4
	 0WGlq6xOiKsGWMNMeAsZkbAGSB/fZ5tKqM1XveruX3Kmp2XuX8yd1JK2zh0sp6zQzU+yP
	 dB+eA99alwONeZbBeXS0fMORF8+1+s/O9FX+cBJyY0O9hKfYS9CKNIjSlWK0JA1zg1h0B
	 b5hBZYiLzimpaUeyrePkgNCkI3TXsTiBi6EqoEx2P8R+xcMSEnemjWKPvHxc7827uAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxZtH8Pt;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983E7606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983E7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxZtH8Pt
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so2157348b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252860; x=1797857660; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
        b=jxZtH8PtEjG5MM4/WvqvXn/PH7jtbWv64Ie3keacuro+HrTxhDh0F7f0NuI7Kx8Xzm
         fUGEJZOF0ZIrlHNQIvhp9lkVBao/CWRqZzq+wNsS1X9SwYWdnqn+++u5GsJ6bO30g8YQ
         hbDty1Vcg1xLrHpmqXx4T/d+bWnwtb5IZ0nYcXBZjt+X0m2VTjF2U7lI1I6dP0/ZBNp6
         4yETuB578a71a35URNB5quRcsYX2L62sdV473r4UOs4Jd6gFwD/TEuWfCpLBwnzcTKw4
         mbFFCcIwLDI22ZpzwvS4iOTDcQlLtXqqR9R1csv7PGw68DR+SvwCVMYj9KB5rTsaITo3
         TXYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252860; x=1797857660;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
        b=jBwMkEaqdY2geBundn/bgPHl5IMGflxOptumDzJhfkVUsPNrsy8Pv8KSBNnnsXq7qb
         U/tGjYhaZeRXdWRr4cnQIFCbYcUAtQtHJs+GY/DoKq329+J2yNqJPkoeiALIq5+qSKK8
         3Xmxobfn3/K73jlSycMJ8EzNAyYcXZUtTBO+msxxae1jtOHDgKuPPI31uRA0TBkWfhtH
         Pz9fc5Am0sBWgKZtqJxgKRZ81DZQjOcazAd+NZw1Dbh2d1/Hj1Bv8zKZkCYGpah+4Y2a
         TLeaW0C64BwFvKnUSRt7m/RE/dqqELMI/VXJk8RKPXdvP6sJ0gDDdSzMCv1QkSGKyamx
         SPbg==
X-Forwarded-Encrypted: i=1; AL+hErGJTN4Z2usll73WJTxbOejlNWvwhFMC3Ss2srjjU9kjUDZFOm8QHCPCJcRkkS6mV4B5c7RMaFZljIJzitc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvamkE6KKPMzKV6HTkLsRG+0QPcDsyQTponMxk0yEC4E2CFFR0
	609nmhWdMFleCHYgCY+kzSg1xxvNTfN6QiSn9sc0dJnmBJTy+l4SDXiE
X-Gm-Gg: AZFdTZdyMMXot5g3yOm83ZuiWO/J5JQETp/LDDGRGuBGpBfLcCOhyD326/1QqnFMXFd
	6YUSEsiQr+/e3LuTi+9sTv0GIKm57KO2P/iyJ8Ebx6+0OKV8CTxe/Snj+U5oF1vX6opkOOpl9qv
	AWgsoIyave2zxg4rQIOL2KAXGIvTASvFV1eZojKtoQSBQ+b2OJaA8gbF07Ngx14BTphi+wRZwMU
	5a+BxYnzLpFZAxWzeEdDcoeA11m7OjuVkwFJRM+/6lxd6L2OKhleSubc85i2/5vj9pVw59+cGc6
	sOJtBgxgn1DPheob0WXrbaSDpGHiAi0x9Pb7d/KanPjGEl8N4cnPkKStAeCohY2efMFOvUkZB94
	93VWl5zjygfBvsHAH9gKHrZNNVxw+GkJ+QQBZ+vD+pPhCQzOLVqZ4V1Vw87HyGUucQxQO4bTAW+
	Orul/X8I1QevHwGJxd1DGcrzXMlhyHC9s/sWVEcM4AcNNhKXhl+ceNtQ5nPQv/QsacF8l1zxuPR
	eHNApojpGdrLs8VIrBk4oOr8CxKTcMYQey+EBovzCdBK0HHlE7Pt9ytxvAsvXbm43yV4MNHTRCc
	stwVd7g32EEIX7AFNcciqFio9+E=
X-Received: by 2002:a05:6a00:148c:b0:8e1:e0f2:4f80 with SMTP id d2e1a72fcca58-8e9ea2d50a9mr4463871b3a.43.1797252859751;
        Mon, 14 Dec 2026 04:54:19 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:19 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Subject: [PATCH 0/3] phy: samsung-ufs: Restore PHY state after failed
 power-on
Date: Mon, 14 Dec 2026 21:54:09 +0900
Message-Id: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPLmH2sC/yXMQQqDMBBA0avIrB1IoqTSq4iLGEedQqNkTKmId
 ze2y7f4/wChyCTwLA6I9GHhJWTosgA/uzAR8pANRhmrja5R3FtSmDCNguu8oxsa9Wgqr5y1kKs
 10sjf37Ht/pbUv8hv9wbO8wL+QqnOcwAAAA==
X-Change-ID: 20261214-samsung-ufs-phy-ad80783c0a66
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-phy@lists.infradead.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

The Samsung UFS PHY can leave isolation deasserted after a clock
enable failure and leave clocks enabled after failed calibration.
The PHY core takes no power reference in either case. A subsequent
power-on can also skip calibration if the first attempt timed out.

Unwind the failed power-on and keep the initial calibration state
until all lanes are ready. Preserve the transition back to initial
calibration after a post-HS CDR failure. The last patch simplifies
the state transitions.

---
Chanho Park (3):
      phy: samsung-ufs: Unwind failed PHY power-on
      phy: samsung-ufs: Keep the initial calibration state on failure
      phy: samsung-ufs: Simplify calibration state transitions

 drivers/phy/samsung/phy-samsung-ufs.c | 46 ++++++++++++-----------------------
 1 file changed, 15 insertions(+), 31 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261214-samsung-ufs-phy-ad80783c0a66

Best regards,
--  
Chanho Park <parkch98@gmail.com>

