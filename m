Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844363;
	b=IIHdExfE7yD/zlH0CB7LvrKmIsK+xFa1Hgh4YNffkt/jGAOAbTs99iDgviA09z6U1I6Z
	 y/4lTq2bv9TJC2pTui02IyskEddB5l1ek1GKNkTwje0/SxVLaTHgg/Ulwz68+ZjOo4EJ+
	 aw7WbIo1slYObkM7Qzco24JYDIQHBElyMEPRrR0j+n8nKBZqJ1tTZt5twosGvWen/mfRm
	 XXHA7oC1gfUp22mGZrgy44MewX2YNFUG0+kz441++pXpgjLHpI20lJi9LYr+iYYJK1FnA
	 Nu0vk2GScalr8C7isn9NB7IAK8fA8sDMHlBUl+/1HAUJ3z02E/HDEYXDGtyKet0+5FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844363;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
	b=cG54mc7VYM5ta5Z+9ptYjl/f6yA55H9v89Diq6rjr7O/rWP2BrAhp6uLzd/LEMkYZCpT
	 FhATxF2GtxT7FgHYh2H1Re1NIReUIO6wz9ysesd75n6CdpGkazSSyywl1jloKBVO5oEf4
	 Z70o0Uh5rt/tofMFUqn1w3U4Pl0cjeFJeAqvxuxAEN9p5zEJ63Y0kpCIL0vY6fv3z0nzk
	 Y+tQ77X5dEEdGf5hAbEmHq0/1WSpJOg5193lV7wZQ45DNADAbWRSLkxIrEysx22iOqwP2
	 7ymuh9/a2XyOUSypdTsK4Da/3zu852CGKFKYph1590U1OAWJaQIarbAP0Zq6UZHL5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a0SnYvdm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CYr1cNIS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBE0606A325
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBE0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a0SnYvdm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CYr1cNIS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844362;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
	b=a0SnYvdm35TfiMwgGLEqk7QRFLuOWd9Y1l9wMwd9o8/9lHsnBcMRP/QWBJFYnk2lrCl8Om
	shHTUHiZyNO7QBIvTkz53gj8UM6pAVNeZy0ngbu5MgAqhdxnC7pS36piVSQUroohYmcIkU
	w7GF52exWIs0iY27XCwS1jGYpbIW/0I=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-265-ZC12qs7KNdCYhUcj6NoX-g-1; Wed, 9 Dec 2026 19:25:59 +0000
X-MC-Unique: ZC12qs7KNdCYhUcj6NoX-g-1
X-Mimecast-MFC-AGG-ID: ZC12qs7KNdCYhUcj6NoX-g_1796844359
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949dc497896so176481285a.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796844359; x=1797449159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
        b=CYr1cNISX9ggCs6hkUMRI4zc22M7yTfzbJqKwOiCzcAKPu5VcnjG4S7foR7++p6y8/
         AkRCXw+Krup2ML6zNtjnNBEejpasGg5B8JnGQ0ZD+7sZMqpAG1sHUVeVa9xqROSW6giz
         kMutMudlNPbjfiCwioXzsqBw1jv9uXCWLu1A8gRI2nD+/d3dRBkgA7FBIumpmZEOZjar
         LSYv5rgPx6JSomkIl0HHiVpn9/z4xFiAmMfrI1owhc3YLL3bdTXVq/+5XRRZKbeRFPbB
         gi5c4zKKLmQ13KLu+fiYZck3V93Yi1HP72jVBTXxbXRbFwf0gtKGXFPKyAV/7hJHgasi
         x8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844359; x=1797449159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
        b=GYGxnkq9StQQES+wBHn4QeEpCWS9AN9MPRmvJGQ4InTR6ljtUl6hQNhNzpash/395Q
         UP9tlFqNTgaVhe+RSoFN5IGc6TedKviNQjCYuD5m9av2ZpESQUEWSWEJye4PW4fSuAA8
         yKTUbfcvD3zarVRRJwKfUpKLNk19uKKGAdSiTNiw9VeUI9HxH2ZreYuQYdHoYO0EbwpM
         NoUOvWBJ2OvPUn3mU6wCcKD7bXNIyPdrftckImEXhVIRdzRjAkl85la+GuMYXJ4yTp6G
         gfOhstWS1HMupaqHNOPJVwulT4YKgfTEMp2QTUz5xODFKPn/oV0+KhnNPu1ZN078VY3O
         /TiA==
X-Forwarded-Encrypted: i=1; AL+hErEFEYKAp4tYJYt5pP9thRNAT1yWPUearOh8ZVXXzXMnidEdeuPB8ud1k+KpEJywQNI0M7DuE924g0jQxqA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BCH/NVc71F0eXBZtww4vMXutVlc2vf7cjh8266Zc67Rg61TEP
	EfR2E6mKKDeBkmVguBq5x1tF7ZZItrx9aDb/69Hc6Pm7akDsDGzlQqO09ZUdyLqDz42HPc+rtQN
	GljYKsJmx0vvBbDezNEIIwyTPpwx2ovOEg6IsOzty6+7pe0tQohwe0NLz9ftvTHNZcw==
X-Gm-Gg: AZFdTZcRGsv+bG5B2Q7Xd7S57eEjEQKm87EdLWYKyoT4843k/NwCoO0UQyOiUc1R47O
	wk/ACkwy9QVDoTrjieq7qgVxDbJCNYZ5c5dntTlTwIkYHC8a6F7OTVCcfnziHT1Aul0Ou9jCQhC
	zSFwS7cp05+QuJANCws2yEQOMUwCLDE8S9wV/gWMaAwo0g1ovqIu34mLQvJ1Obk+UDKh83L44y4
	1QaBB4oyyLk5krvOV9yrUldLVNIoP4OHa+U0DrBi9VdsfIS83K3q1Ab13W96cl7WE7SCeBgkkIS
	Xt+OICkCP8C1jLSJ414w1ZuEa1ieHbMMZ4MVHkmWOfk5jtJW5btA2NR0KQ5lvaHPu/RwqEDWcP9
	S8xNlzw7dwqxy7bAwcy2FBmdNwHG7DSwjYcKU/NrokEax6DhuThoTqS2FIVQN84c52AoYhQghhO
	pUXQUD5oCdSRMgeLENwQ==
X-Received: by 2002:a05:620a:3183:b0:94a:42a8:da04 with SMTP id af79cd13be357-94ac2ef87b8mr656443885a.19.1796844358813;
        Wed, 09 Dec 2026 11:25:58 -0800 (PST)
X-Received: by 2002:a05:620a:3183:b0:94a:42a8:da04 with SMTP id af79cd13be357-94ac2ef87b8mr656437785a.19.1796844358300;
        Wed, 09 Dec 2026 11:25:58 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:57 -0800 (PST)
From: Jennifer Berringer <jberring@redhat.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jennifer Berringer <jberring@redhat.com>
Subject: [PATCH v2 0/2] riscv: dts: spacemit: Enable PCIe for K3 CoM260
Date: Wed,  9 Dec 2026 14:24:06 -0500
Message-ID: <20261209192408.2214327-1-jberring@redhat.com>
X-Mailer: git-send-email 2.56.1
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

Enable PCIe controllers for both k3-com260-ifx and k3-com260-tq.

This series requires the PCIe driver and dtsi nodes from the following:

https://lore.kernel.org/spacemit/20260727094726.890179-1-inochiama@gmail.com/
https://lore.kernel.org/spacemit/20261125041523.242588-1-inochiama@gmail.com/

---

Changes in v2:
- Drop USB and rfkill patches, which merged in v7.4
- Add a patch for CoM260 TQ (K3 Shelf cluster server)
- Rename the 3.3V regulator to better match schematics
- Rebase onto current spacemit dt-for-next

v1: https://lore.kernel.org/spacemit/20260928231807.1757995-1-jberring@redhat.com/

---

Jennifer Berringer (2):
  riscv: dts: spacemit: k3-com260-ifx: Enable PCIe
  riscv: dts: spacemit: k3-com260-tq: Enable PCIe

 .../riscv/boot/dts/spacemit/k3-com260-ifx.dts | 45 +++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts | 27 +++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi  | 33 ++++++++++++++
 3 files changed, 105 insertions(+)


base-commit: 88a521f887abdac4c7a1ec447f69b9da41647bf5
-- 
2.56.0

