Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210625;
	b=5p+kAvFWwVskM3TILWziup9+pcfVW2NcLoGJPPxYxDWBIl7UVLBjM3hjr+zeS1I9e2i3
	 EJCbDUVQc6FwqKEB8W5CxhEBGeBFz2L9DRsKFYMKxDkz+ltMLWiSmbexZzV533dbSZ8F3
	 Nl52AOea25eLrYgyBtxVohhgNOn2zxdQPZCZqKEbEqFQRuskgl6sp42UDXt5E5xj2qMSc
	 PJIetgJs+xlWmoboy61SYe4i+u5N51T/g3jhwTerJ8Ehi0MX0XBAUGOmNjQ+yJmi4+/R+
	 /EBYceMlY+rTwS36VfpDhLrj68FFFRRy6PwnxOf2ly28pwwvEG3hQX0Sl3IsBM/f/TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=;
	b=KIN2dzQ4Vq+E0pIxU4J97LqcxeMGkVyvDvAxJUi8D9pnAFvKnKzU4h50iOlszeEuQzCi
	 J/YsAvlU6GAG7Xad8QHlGwKRwhPK9t35Pd0SqMXKL+aeu11vxqsRgafalgYEs2ZzijyLk
	 uhv88h5FAjymRhVI54J0Qw9PrMObUtGxll9WTvy9PQ0Imm3ExjzDBfxwBSwqc5RGrB+3i
	 iurmDTLuCFxQ03ue9QUXA1XmxUzGuMDzyqP5om2mvwCYmghwDV53TGoSfuSL+jxqDsPhK
	 l7k1KjHnGpkxz+hV5fLL1xbkeb6m4eJyhXwr3cTbQ/eHeNFy/fG18jjifMoyp4NZfxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9B+gQie;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB671606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB671606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9B+gQie
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so1274518eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210624; x=1798815424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=;
        b=r9B+gQie7+6qXDwCY84ifbzOIqlnem9IUbSuc3vXUZoZ9XUsdOkucc43WcYRzxCqNa
         Hx/Qf25gfBauIE6hNT5DkNWfScZsKjjML9Elvci7ivINg6nXrPTpin2hRphWCIXgBNHL
         UtDT2hX6cGWrXOgvYITzoLny7uAJ6K38phCA7BOsjU60B01rLvJ3xDdPiZ2BdQJ6cHnE
         GLO5ycyiEhPHNL5kNao+vrMl/Tpblkxaw9rmllfOE8OKcQXi2LBsL4ZwAERW3Gw5PpRY
         QBs7vQeZl+TXQVuDRFN7z2s0/T+K7L+xUx84EvRGYXI1ig9XsukweyLIlkdqwmMyUumY
         8B3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210624; x=1798815424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=;
        b=SIcyk+Sqcxi7/81ss8ZAW7Lw03w+JAFVpRr5l7kO3feJq2HQ8pl142ReHPCXglcOEH
         uYNmDi7L8KPAvx8kFlRrM+oL1kr88X07SFkfdQp1bcAAuxC3AKbP0BEKbxe7VuNHkNV3
         3su7aWoHPVMDpYbGUxLer3ULBbBUK3rZAuYwj639hLrk74UIEwDXmfK3T04A6+aC3XmS
         MlGlb/ayt1atRGA5ukciBZAyx+XnRezucuVXvn4uZwyZrOpQ+RiOpYrKyf07GWH9bO4T
         v3pJisBbD2dnIpKGDZaqSyN4CEJwJaDtpO+BbYZ9+XGAz1Hm6MqqHnb/x8PygM+HsJl1
         UyFw==
X-Forwarded-Encrypted: i=1; AL+hErETuK1xxECe+q9hEvd6eBcxC7IIaTeeKo1LVbIOSPyqHvyKz3lwrRNG/JPFRSY0k65iVD5xfTyd+SiE4+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu9KyZ4Aie6jPNUaW8L/wQF5iZU7LMjI6a/CIHpqy0FlFqqD2B
	vuMoMuEd/7coCKB6b1shDQTVLJO1r3HkmajRFgjT5XjlXB6ic6wMNsGJ
X-Gm-Gg: AZFdTZev9mEtAxsuoSPstDm2hyrS7nRvnMDKlTgXhQVBPI4KB2gJX+Z4dyoPsqtf5m2
	/iGtR063VynapTLy/Ryzkploiziz7/WQuwZnYOfcAxrdSXKUg8BNgPlxt950xL2Cypui2AW8zd9
	u4Evb4Ib91QX1H4cFrWLQ197D+lFHKaFp6H/7IbCTUiM/qN+1GBKkY0MOEVkJOnu9Dd0oAldVUR
	Vm6QB+va7vdtybjH89MhEkAV1aRvtFR1VzqVSDr+N56vX0gShdfBvTtzlR8Hq0rrCne2Ukkuqdj
	0hdR6GnyuO7fZhMUZ8oxPf2l5QBMnXxU7JMw7JZ0gyMT8yUiwgY2gTfYY7my30iDWXQH6SQoIh5
	fRQHxhe8QZHcEmFo+mnLl2HHfnyHRKh878injmuKXvfsPn+SMAd69KSESN3uFi7oD53OWtwK+Mx
	tvB5NfkzCL24o98PgvQxHXyGvH/957esSVnn0xftH9w9wCQQPs1+sP2LTrdoZ1wU264QUXLiwUy
	4fK74y8bIHqPkG+Detj2TTCBpfGR2IyBCcLxV56ZmRO5KTNS6w8k2S3ly0dh1byGpjYopOpnAyf
	BkUDdLxpbTYS0CFRtXqMh3lw6r0jg+UIShGpjCI38FsKjUGURcXenGZw6vd3HZ0DqjpsFRdBrfL
	u
X-Received: by 2002:a05:7300:434b:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38b27831528mr16352472eec.18.1798210623678;
        Fri, 25 Dec 2026 06:57:03 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm58724035eec.4.2026.12.25.06.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:57:03 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: andrew@lunn.ch,
	bigfoot@classfun.cn,
	coiaprant@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	frank-w@public-files.de,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	pgwipeout@gmail.com,
	robh@kernel.org
Subject: Re: (subset) [PATCH v3 0/6] arm64: dts: rockchip: fix GMAC clocks and USB OTG power on RK3568 boards
Date: Fri, 25 Dec 2026 22:56:50 +0800
Message-ID: <20261225145649.3883587-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179538782477.3150822.9311810146574826911.b4-ty@b4>
References: <179538782477.3150822.9311810146574826911.b4-ty@b4>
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

Hi Heiko,

Thanks for applying the series.

I noticed that patch 5 ("arm64: dts: rockchip: fix USB OTG power on Photonicat in battery mode") was not included in the applied subset.

Could you share your thoughts on that patch? If there are any concerns or changes you'd like to see, I'd be happy to update it accordingly.

Thanks!

Best regards,
Coia Prant
