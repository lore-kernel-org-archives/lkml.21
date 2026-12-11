Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030219;
	b=b+7f/CT/cJPmrqW61Vr3mxbsYItY6CM20RvSdpVa20gm24UJkmnIMmo7RgCPlOsKFrfW
	 CRI/PFaNj7tw2ipkxZXpuUNmwsOmFLtIy8JQxA0N//icipV6bX7HxPM4zwQS35arULmFq
	 h8oI7NBM/k7rSFIXjkmmJvS4ByhLB0R9tKgJZcYi2IdkA+hoUMTez+QJ2kwK0SjwIdESb
	 AiPnlok1CvDoPJvd7ghT8UnQXVTmPze+AZBMBrnmesD6zICZ4n+SVBBxJ/uhKHUUnIy6Q
	 Gj3LEGZTcvNuvvTJxTSWZTn2RrRR677FdBrr/KeTw7vM4nLGJ7tm4KxQ0Da7RbXZbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
	b=MJVS1Bl62JV18IGFKcLtPaNLxnyip14s4yk7eFN84y/3pIJCP4wal0Vr/iw9MFRjrDPe
	 ON2eKkPKgHLNGe3TbF8GjentLFQSTw8K3LJuOtnOibAF3q4wL+Ptvm13j0S04+Isrh8KG
	 CxsS5/9w9TQuIwi6MYBawSmmH60gVXOxOBt7AeNdIf/NTzhveWqUWpovVklprI2g9OIJp
	 iPWBJklcD1cJfpLJyz2ccG3vOMKr1R1XjWNtwuixJ0iYX/VKOWwOuiTbrVZup4efX7GTN
	 ZiPf1AevMP6QTsouWsxX7ndp08IprJGbyPNVyShn06hlYVT2VgDr8XLcDm+FDqa0Esg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yu7AxaRz;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3502F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3502F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yu7AxaRz
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so232829066b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030217; x=1797635017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=Yu7AxaRzbUGn+Xd+wg/f/9t0kcUMFsClvw8tfwn0LKJdDJ8IJ+DOs+TmHERmd7f0tR
         QNIUAU4sxeJdvrL2n0h1P1+osmCfFZLGRUJfd0OKn3TNBMW5sZkHOn384H6dNB82OJg4
         p46wyRl76j2EgXb0HgS+8ktloY6xQ80f4YF8Okh4gXDvOCU7wsyCiHgR/OvH8qh6R1HN
         2Qk505MZrjTxX9Igi8rqA/Ex47MM99AOC/7vPgc23wLDLjCkGTYno1joIplHsgDEKSoA
         g7aBoR0yHhQ2BQwH5EOx+losSptOTWaw/y06Sr4ocCWIZJh0Ra2XaLJ1FbXiJ7/5QdAq
         ny6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030217; x=1797635017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=rKxja33q9bVHqQUHn4t4cWTI31spPItqtWkHyj6v+nYOygS+DfOnMi/tLP2ITIWAJp
         +Fex1wkAbPgjEeSGhqtCrc6jhd09xBDPN0AiEOqGZBN+gjrdwkYJvbT8UX8Y2xHFsFgQ
         Rv51szYlCfKydJHHB2dguw+Ve1kEuMWcRVAGn9Feotka2rzSjPOUrm7yNWba8hOd7yxQ
         rtSxTVJ4VXvo+xaQ9u0pTY2C+tvIU85gr+VvJfHHLM4UKxYwGWrsjbBuusw4Cj+PCe1F
         FCE0Tc77AoQhDdE1PKMAfGeRPiRxbeqHg7S6c42gArlpH2VM2BKO8+jzASjoR7a47CXm
         N6dg==
X-Forwarded-Encrypted: i=1; AL+hErFsEZTRrNt+ydPiAa67r5kAK4DWPgMX24OX6vq9svS3oMFvj8nVFuV2086PMErC1f7dwqqWBFV9NDpZVmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3rqZ7URWmeg+0NDmbeZIeMAsEMkjagyzdWdy8OApPU3ZmquAn
	mYxBQOtFjVjJzi+g42zPWBHEP8qbON1TB3WWGdl35BfEOzVuNMCPZCls
X-Gm-Gg: AZFdTZeP0Qa8nFv64zDi43KM1jxHLyL08LUVVORT+vP/8APkPpza/xmOiRKmwK1BTK9
	E8HhYurU/RV04hMvZOtxT9+0A8Z1tHvIbqvAMklAlOEempV4KUfz1PGkXcpiIIc3FSGIowBAIU6
	iEJzJzE9zEYCux3RChXpyQOvYX88AU+9vAM7JoRW3Vgrn/LPIfg/mlBw79XA4/SArpxLXp+IMyl
	rp7Lh6FzYM2VL0QL2dv19dWGqHfMligfvezwnFVJ1VGRt9Bxabtp/M10+YNFtzb+xl7CEjdtAAZ
	J+62zTrZW4MJDi+khJKLdcQee/Cs/yfo6rPwKtQuGprIDq9LdMOc8fRP87SUeaWLg8i/l1j2ZN3
	5dbXeyidoMjZE7FN5Aidrr+y9AFQKFD1vxY7EHDN9lnsR2VUOtuXq71rHIvvSYI1p1bzs+DqhvC
	ptSTGYtpkd5t86huKUHXItEG9+n3J8F/QstwzuzMI5ik5NbTb7JlRIAqRpKJ5jBzY4yh2i7XZxX
	YdmJp1Kk2S/rcuRzQQ8J6c8FEcIBLBzUaWRLyzAi6d6b1/AQMIUfPKA5tqE73r8FwZCigoeBixb
	5Y5tBKZZiYTGSwRc433s/hXUv2cfo2xSElCttRQYWkVCRCQnQpiJIPdx6wjjyha8Eecbsw9ycZo
	=
X-Received: by 2002:a17:907:3f1c:b0:c55:c418:4c30 with SMTP id a640c23a62f3a-c55d1155e7amr295155466b.32.1797030217287;
        Fri, 11 Dec 2026 15:03:37 -0800 (PST)
Received: from lfs508-Zenbook (83-238-211-118.static.ip.netia.com.pl. [83.238.211.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae8b0sm130200966b.55.2026.12.11.15.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:03:35 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: Laurence Oberman <loberman@redhat.com>,
	linux-block@vger.kernel.org,
	linux-ide@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Johnathan Chan <johnathanc@novasilicon.dev>,
	=?UTF-8?q?=C5=A0imon=20Posp=C3=ADchal?= <70sp@protonmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Baolu Lu <baolu.lu@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	David Woodhouse <dwmw2@infradead.org>,
	Will Deacon <will@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Aigeus <info@aigeus.net>,
	regressions@lists.linux.dev,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when integrated graphics is enabled
Date: Sat, 12 Dec 2026 00:03:17 +0100
Message-ID: <20261211230317.809355-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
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
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> Since booting with intel_iommu=on,sp_off avoids the problem, disable
> superpages early during boot with a PCI class fixup when a Haswell
> integrated graphics device is present

Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
this patch, booted without sp_off. This is the AHCI case I reported in
https://lore.kernel.org/all/CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com/

The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
superpages"). There were no DMAR faults or ATA errors using the fio
reproducer (30 s, 12 GiB read at 411 MiB/s, err=0) or with a 4 GB
write in 4 MiB blocks (dd bs=4M conv=fsync). Before, large writes on
this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
ext4 corruption.

Tested-by: Łukasz Sobala <lsobala1@gmail.com>

Best,
Łukasz
