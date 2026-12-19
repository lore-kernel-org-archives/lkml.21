Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641915;
	b=NHDC0e6hagbRnF/yGaS7PJtZzmDEUC4NW4ScJJprviGD33hAz7bxRrOY9MQwp2kds7Jj
	 N+pC3gVAL7W78nW9eyGq0CsAPCnm3n1e5fkmCuknj7yLVfaNelW7v7vfxypZB5I+qJ3wf
	 Cnt0ffVcTAdagoOZigzN8JQKo5HFq/CudMtchAOfQ50V1oZRejJzW52EczVMuX0erx7ja
	 PamJtl/t5VP0uonqcCzCAafwsnAt32jC5Iih9P6Kra2u/vYc6NUdjmX5i3/ymvgeccdUD
	 XwK57XpjUZ3Y6OJeWrqiswNvyUtP72iaFJO8V3AoWpn86RmViMrxTsfSXZwifIBpM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o7VtjJdgILPm7olWfsZS3lOPACBNEv2uAAqkNvtcVKU=;
	b=M4bQ4xgTphMwfCLAil1Ui2OgTPqEXnB2nzRUpPWC4ZOpLvO4b6qGUGIEHCrdbBTB3+e0
	 Ys+AhoKyhj5XKvB7AqA4DYJ5v1flDF5A2exp6BbIhF983VgOl1IKlPAaMluTOXoN7YHi3
	 kMtHDSpQxduHzcpAFIOo0G7u5PrMI4Z4jJLY6vdjggd+k8wZbxalCumVgCEK4XJo3FTEH
	 hxhgWV6jS+bBAtkxpF+hJknOfl8pYuxp3v5EkbH0qrbSTABhjQMSUw9l06CI9gkRQndi8
	 BzK5I7AVWk1BZ+J4iKzNzZsk3tlNiy+Gd/DlY+KeyViA5WkxGCAJYuKeF3mDNZeQ59g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDekgD3V;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A532A606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A532A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDekgD3V
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c3441515fso141748985a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641913; x=1798246713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o7VtjJdgILPm7olWfsZS3lOPACBNEv2uAAqkNvtcVKU=;
        b=kDekgD3VLJcqrzhHyrsYh4RCR92uIHQPTl9FCCi1V3pp2rfotxCHvFmMP0oOj9E1iD
         YAMjl4Q0WRj7qpk4Spu7WSChU9/2I6s38BOv3+tfGR89Yd9ROqOwSUTr2KqA4Qzga+vg
         4RQd0h0RfuYj2B7K98nWV1yc9a3A0QVKTZw4Tmjarw0K+xp/u4+9HKkmsV43Djj7G7tb
         OsrorN3KSnJ18zpZqgyNQhPH0rzEtzmLEBhoYSLdDjNqImySlM3wCzZNf1FkXrP0xfBe
         0MEnXmIebKBn1+3Yn+Zs8CDMQgh100hP49+GsEP5E7Ip32Tye8Q+rIs9Pyhc5WiL+X0g
         Zu7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641913; x=1798246713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o7VtjJdgILPm7olWfsZS3lOPACBNEv2uAAqkNvtcVKU=;
        b=hamwdbRKzgtZijm2P8rOYUz0MnW59OjGofHpMxVGkQslJZvs3R79F9tX/Gtl+6cNVo
         scW+Jd7OIGwbT0gkyp/+BgcjC/wEnt/wS8+lCra3Nn/6T/KFHBbaxWixjBQ1vO4uSnqi
         55c/Qm0cXH0p36J2TTO+QZ4rkcl0Qg8Ve6w3WSABotu1GsuM3uatEcCJGcjqzmDiXtLG
         0a4JyYzMkV6Ub2XxsdFqC8Q80mc2EswdSmwhPKGZv2m/88sM8yfwdUijVSRa/sHsxJIe
         lFPzxoZapdQqFwCUGwGCDuvZJDXCePEdxPKIr2buxXf6HzGms7jAoY/KUjmmxPiNul9d
         b4yA==
X-Forwarded-Encrypted: i=1; AL+hErG24VPXIU/n0+I9mDykbNJMO+3qtlcHjik8IGsH71a5uIwScpAVlX9zIWivwHE5D3RO4lvH0w9zFWGy0tQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc/RP9jWls42Wdc4wGhU+uzue70ms8XgXKDORvIn/QvqkOAW85
	AuQjQUbyCQz6Lv1iOkzWMCGu9fAGxIAqOCOcqD40qphSSg49NSml7ABP
X-Gm-Gg: AZFdTZfAHo6VZH/IuikZDVhjIKIbiXoXxaX526TdACZHoASnJ7SBLhxg097ulv6i0wu
	MqOd0f1WHFUSKaCc/ZRoitrf3hnsS0pCteVmN9AzA73j+Di1lUyOo6HJ/9MeUT3p+TXXSlZCTh4
	DqVP91oXB0gLt6sTPt9NYQXoWuhS7cIWpedO7JX/IoEL3mUQCS7yEhHDRfclYuYeX5U17Uld6hQ
	gVaa/jg0MeGISfk6ggGHg7oNddRZvO5BC475Ifta0C+rW3EXs7Vq1teM7SaQOJtak3AsMLUw4cL
	wNejzIyYBB9CZRO3Exwlk4sElFV4DaQrHmi826X54WDskqVuz9Ggcg909+/6QBy1p9Hzm965kdG
	gn1kNIadW/1awuWjyKhwio2g/EXi/XEqSq4/pEcLK3XISCze6Wr2fq4YKapLnfUL0emZdCoCKCe
	2MouUvdpbPitzvLPYCTngta6hNPGs65kbVKGH3xQ00CwvASW2u3mmIFTUxmcArHAj3dnAex8yzE
	uszrrgnMc5HFo+8i9yZSv/jiKVWKEzTAe02F+7O0buIEF28Jtus9R3ugcBDkaATjhEglFksvFCm
	jd2fY2oyxF/PAv3DZ6D3e/VfmRsbkzLpbXwyRoqNJaNullgP5Wj+Ywjt+JfyQc9uAKoaTqfaox0
	ZCbqvkNzfhaBcWo6xkRuXoytm19h9GfhLwvoEuTET+xx8bgXaz+K2VB2l
X-Received: by 2002:a05:620a:bc6:b0:94c:a0c9:4daf with SMTP id af79cd13be357-951df42e5a2mr56949585a.31.1797641913609;
        Fri, 18 Dec 2026 16:58:33 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe1709sm16925785a.37.2026.12.18.16.58.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:58:33 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christian Brauner <brauner@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: keep the current mount options on remount
Date: Fri, 18 Dec 2026 16:58:29 -0800
Message-Id: <20261219005829.91429-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261203212049.31360-1-evanfengff@gmail.com>
References: <20261203212049.31360-1-evanfengff@gmail.com>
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

Hi Konstantin,

A gentle ping on this patch.  It still applies to the master branch
of the ntfs3 tree (6ad211033e3e).

Without it, a remount that does not repeat uid=, gid=, umask= and the
other options puts them back to their defaults.

Thanks,
Yifan
