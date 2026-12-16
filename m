Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423306;
	b=c+sA91pK6NROWQ2BB//AdeIfqniF8ircYUwR7cLME05o5zAGGUa7/ZxrlsquktwGnS9X
	 vDAKhJerKmYrEaU7K/mGjtlDvcJMB8moxZZP1e2PhMGEnemUP5fBXi7G5eRa4x+DVT4zF
	 7cz2aH3AM4sUHHBvT5gDM8fmOt9ByyM1iX5/peY/R8sNTyFbIha61XsXRn9g+3NbxGaMk
	 4AdlB2ZcR9scaTYrY8KcHdEfXLKGlokkWQVNOy8pX1ctkOSAjraiDkXyNnRFufLmybN6W
	 cWpH5tJzzxvEvGQxPxnkQEP90MmQBwNC5X6cgK72vxbe1yFXUggsRwdya7qC/6gh9Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
	b=bixdCpMM/E2u4eUIaibSZCyDqDY5rqaR0dh+ZvU5oloBlRa6vVU/M/pveUD/Piv2jnrY
	 SjfZ9n3uqL/dwqbMgcWyV3O49ubB59qARs9CUfOLSkV/zLc2RI5sZ7D9Wl1e/iNELZGAf
	 Hrd6aRDy6L5rWLli9YfiwESLt7Crrn0pxA8eHmaNwVMFH4GSyUJAhmPgnII0oMhVXeHFh
	 c9tZI6tlm3le5oknqym1WoSlXnak/JdZWa5A5kraPTm17pQUDEQOuEej37qYep+2a6Oq1
	 CFI2SIYACym3zAq1KNHydqI1NZK8DvGoOXcHob6+kCU3wU4qpHdROe6BHJCR5UvhdFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N88uRN+2;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C4F606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C4F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N88uRN+2
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so841337a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423305; x=1798028105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
        b=N88uRN+2LXcCM6/j5BAbrhCUS8aShOOeswOv32CKj2y2ZBzY9qtafV7o0M/01ZVESI
         j8xXoOKQlwCe9rfmBXB9TEIVcdsLylvTuvUTPagVx0MYs8ZeZvaH+dQuGFWqPQllJv4M
         96vCt54z5haiGRystYmozs2ew9Vih8LnR05xc747c52UVoaKD6wb/zhHLXFFf/Ku4Ihl
         A5Q10eQ3tWJwjxgBBBKwbapw2wstJCvdcDVJdBv5/kLFSa2KSJVsye7lo4aeQv+W4OOu
         +S8xvYYvQgjCbVPrd/bqiHdbxDSZvjXiFEv2FtchyAEzu400gQqGGRV7dHsN2GcYEfOI
         sXfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423305; x=1798028105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
        b=mHHQa/6FwU/nzjZDKbTqeXR2/SDhUFqRmxyOTpYnhLH/4USYipPgbivWkiUUe+oU5Q
         pTGrhIIvcZnBUpC8kz8Ca/INmmtw0og1Rje+4OIbzdcUOxVaM2D1y5+8+g3/uUDwyHmz
         qSE3m8c2mB6oRDTUiOMfnbrlyYeZUq2TnjhSaVjhhMJ3yFWLxiGa7BWytUBQCxOxaIw8
         4BODNACArGQtEd1VkuJR0KkRnphTERY0DOmbZJ2w+jKLXAMBwxyTzMgRcQYRt1wKBpWG
         fkw7CQxLhJX/k2/POVGhg+WVMQMmexIl8Cem0hq5zQaa/xKZIffV7xBGGgOiOe112MEJ
         I88A==
X-Forwarded-Encrypted: i=1; AL+hErHxRM02UooXTbumuWWh6APL+/dSEQ6IBZFj7yLX9uYHaASK+teGC23QIEGT5rxf0FczoW+aJDH5W3RDIEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmzBxYZ9Ohg7Ha2Vvv0Pl/rOAwsG6ocMmlqX7EWPFNmAaMGEhb
	+cbwxiDFJWGYnqCRASk1kIYm8iIU8KbVVySI5nKnTfQVZn4y+tSjLZ61
X-Gm-Gg: AZFdTZe2onLLJnGilTyW+RB2LmVj3qy9PipXBaFAtvBnoXYLTqoEgCdcszABfzvb8AM
	AKtrDFFqK2cp7eGCH0g7QW4V6KnF+EjtJyKmJL8pJQ3omOC7tI7RBb2qiXd2KyXALtoYPVG5Yq/
	KLlHz2o9MqmGVwPVr1nxjz8G8XNu6lwlTfJBR3RUSgn3rMOGZXyJE9kSt3OaxUrlOkBCJtEDH3m
	ZY1RiP4lhksorzhkewDhFEo1cCabd7WEG7e4q0KsasYcBSUs69QiNzSv3xOfdIgzvK9kIsbOSWZ
	k3/ArjMuxudmWjVkBvq6C8PfpIGevt2H86szr83VUOdNlcDSrvjyXinWuTQ+okz3C//EYqO4sjA
	KP1iakiq3GftWu5AHNuEK7Yb66aLar/PCQtw1G7+v2sTcfVEx7VvPK+tiT4ygzAJIdTDh/xCe9q
	E/I+azM24dsukwmSHjrxIhaVBN7F80UiOZ/HB0C1p1eva7e5PRA19OnxNZZFOq770ibgf25kcyW
	RJ4Q2Ed8hRbHhc3nr5LPgMIELrfErBJI3QTW2Y1IHRJ9YQbcvrVHvTOUeJukn4Uh6Zp0Lx9B555
	9jD7EtNNac9kQUNM6IW8veCAh6G0qC/z7HjFNk7zBPH4cVF0gezLcz4nINYtp77TPyutvkNbx+6
	X
X-Received: by 2002:a05:6a21:8a89:b0:424:4bd2:e1bc with SMTP id adf61e73a8af0-4282da30523mr2393709637.4.1797423305069;
        Wed, 16 Dec 2026 04:15:05 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e750sm2560285a12.3.2026.12.16.04.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:15:04 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	Yin Li <yin.li@oss.qualcomm.com>,
	James Morse <james.morse@arm.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	trilok.soni@oss.qualcomm.com,
	aiqun.yu@oss.qualcomm.com,
	ganapatrao.kulkarni@oss.qualcomm.com,
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
	Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on DT platforms
Date: Wed, 16 Dec 2026 20:14:54 +0800
Message-Id: <20261216121454.1333864-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com> <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com> <9edcc425-0884-49bf-8402-0f435af052d0@arm.com> <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com> <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com> <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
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

From: Ping Li <leeonion.muyu@gmail.com>

Hi Ben,

On 16/12/2026 11:26, Ben Horgan wrote:
> It would be good if there is one. I expect it's still at the
> experimenting on fpgas stage though. I am not going to impose any
> extra prerequisites for new DT bindings over what is imposed by the
> DT maintainers but I was under the impression that fpga wouldn't
> count as a real user. Please let me know if I've interpreted the
> situation correctly or not.

On the board DTS: providing the complete DTS file and merging it into
the community may be a bit difficult - it needs internal discussion
and will take some time. That is why I initially shared only the key
part of the DDR MSC node, which can be made public directly.

Yes, we are currently at the FPGA stage. We plan to base our
subsequent production kernel on the 2026 LTS kernel, which is also why
I am pushing some of the MPAM features our platform needs towards
master. If some patches are still under discussion when the chip comes
back, for example the device tree series support, we would have to
cherry-pick them from the community first for feature completeness.
But patches that have not entered master cannot have their quality
fully guaranteed, and that is not what we would like to see.

Actually, I initially assumed the DDR MSC would be a very common case:
after all, MPAM was introduced in Armv8.4 (as an optional feature),
and it is drawn in the MPAM specification's diagrams.

Thanks,
Ping
