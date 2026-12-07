Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684892;
	b=3m9Hy2cLQkFbO4YdhP3J53Txh9mZtodeew0tccqgPIH9cWOkv+06D2wkPsOzE6CvOBvr
	 1r25L+UEXawN8q1ckAmq9djooDC5JJML9SrtaPWyOijXEWDL1ge6Sx0V6uYKibUif9gvN
	 AX5hAKoU8iwYMzOgWpVtfpqSN8MQh/xeKyY1qvIJz0IK4zFbZzDTqvkZXI6UtliO27ABh
	 QSIY88OPeImB3dLHE5XlQdlxK9VZurK3/FX9tVnLsPg6PJsegHPBCqlE4kwmq8SW+TvJL
	 X8CUtncn8wHVzPNakFZjIRtsD2O9Quj3QKj9OVwSUzHuUUq7wtY8XTvHaVYJ6s8syew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TiAhj/J9HNhcju1xWWq7TyRLpoof+FCVs8ysM0S9hDk=;
	b=fpe4TX5H62vylp1E8e+yri1Df7VXF9Ie5gtqZSe4GLWrMY48Rnk0+ZDMIyHIxwVum4vk
	 K4YMB8CSmLZeo5xx0kOPPtvcqSj+jRfm1512GkQHlCmyXGD88HDEXc18cPdvjlSlov23p
	 xTxCZQdnYPW4otxaYNhxVYBiI94eZ01TazAz+6NdGoAWXf3WsQgshmLKsEqjJEaKOTiJD
	 8kCNgt9d82229//g1r9DdLV2m/aJZaQwgQ4zawQEyeRkNMWmBaTdH75Ivzrsea9WFC3WS
	 GmoByvZQHbsIYKdY2uCwW2wFPpXAb6GQNfRU4ilHr1MO6jQBar7p+O5EGkQGfbLq5tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mxo/P5FM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC08A606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC08A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mxo/P5FM
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso4238848a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:08:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684890; cv=none;
        d=google.com; s=arc-20260327;
        b=sqNrYui5wYg87yHeEenRFlmo0d0K8OfduKAdhphojFmNpnvSc71CXej8fG1AJCurgv
         keGmIs3A1P45qBzEG3f2kwpapYwwTlrGwsrqohn94banrA4THnK80lqz4qIeoK2gqFqL
         fXYLHxlVMozGAhAQJqE9tDhpDwDgsK/RJnV8GBIIxucSoQ0+kLr5n83tdbgmWuNANG20
         DWPkK4zos5KrqO1tTvHX18Zj5Lj/DVHtZienOvRSD2bt4o6Zqr00Vjuq4pfxXKY8261f
         cl5A2ulRKK3MA2F1wIs05ttSAbGx4U6aCtntImMRYxsDMzxJ+OO76jxZ3sK0HnKYiPO9
         VEoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TiAhj/J9HNhcju1xWWq7TyRLpoof+FCVs8ysM0S9hDk=;
        fh=GLd/Qm3m+xorqFIZYmpeEYdFm4VRPnAZPqehJzkZcFM=;
        b=iirObmV4zSQ80N18BotHP/COQgQXysb9EanPTk4OdeFN+EmO/rOUGSw+71kUivUOVE
         5GbnSoRNWUWxaBrg9yph2KzW3P7qmVUVcZ0OYzLUQnnKt7FvE7nTRWWZDdLXugn3yJHI
         P0K0rJOV4mTNkwqtWAw4qeAk/9SNqfLjkB3JnlDgS1UI/hbfVkuOa/zxxn1SRwTk927c
         hJ9IBO7IHbSMTiozP4pz+olvrFZnC6Oy0xpn7zPh6PTxIU9DftfFa22SY2s+X1oSMY2R
         au97plyQAp4Q3Xrkcy765ntkwDDlTSc7C3T85gKwVo7UZMIacVq4EwqzqoQFEaWQvz8B
         xc+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684890; x=1797289690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TiAhj/J9HNhcju1xWWq7TyRLpoof+FCVs8ysM0S9hDk=;
        b=Mxo/P5FMAF/MV3e/nKMKnjQqmqO2KKv22xxu6Bfi1qtyv7LeIy4PTHwTZIVNJg83bf
         HAFd/u/kfjwBqOgI73brhFxBhNZB0ZZW+d7SkzwUDdTGxr0GCcnq84muvYo1sgHoIk5U
         sdzCAZBzOhnn+n1SKIlsitrZ5LZVWwS7f7LNiIDFfJJIq2eko5+avPHuDOy6j+cK+9he
         AGMOsitBQAKKhbIpLQcGN4B6wm/nQY0aJxCDshDwfwOdVoJImG3e+hLHqNOmnBEfdMt+
         xA7KA/TPaulGgWFz7862Y7/xOvxmVpfZjZGSd1il9paNIRD96aPYaPlG4dT1P+zxOtf5
         R7fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684890; x=1797289690;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TiAhj/J9HNhcju1xWWq7TyRLpoof+FCVs8ysM0S9hDk=;
        b=r48KCmqFZGnaMVgiTTR+CGrCuM7nvDRDKX82++ImpCi3TLDjM/2MTKBJKrQCK12fjF
         r7pqN6NHwtvjxMgr1iQaNnkmRS3046mv/3Y9kEsYOga82GvBlIr0AgIjkdoLnfxkwj3Q
         ++SGaYOHiUJ2GEd5TWLERtODbj5Qx8uG+eDAKOr/puUKYxFbCAueAtlnXiX8WanI9pGv
         468OqioBiqC4QiAHPd644iQrJ9zidJ7WmgQKf+425GuicxaOaSjhFp5F6UOmPQ6LAltl
         C9TGHKecllXXECKLDwjpsVjrI72jkjpddnfSbTaQCsVRkOQBSljcfNKtTepoDHbPwpKX
         /rZA==
X-Forwarded-Encrypted: i=1; AL+hErG08WqAeM2Ce8FC561kGmPm9ay5b70wBRp9qgpphxN/l3s1VPPEOWxsq76M/oPFEv2WYYiHEPsuDw3KJDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHw+Z1uiYP504c6Cn+taGjx5lnaRDok3gjyMY0jinolnBNAKvh
	hI2s1PGh/obsq6YoSpVKzm+q8BmKpDnsWDCm0gKZ+pVnIEsW8tRB1cYLy4OBzqZYYIW6YE7FJwJ
	lxKuk3mHIlN36Io1g9Qffj/cNY7wFXm8=
X-Gm-Gg: AZFdTZeC+Vz8hlO1gOx279XKsgjrNEL9OjNJs6NsL/xjffO+YSk7otvKsDBQSy3Vt8y
	Yz1lcvuINRWq+VJr/LBOsP5IrBupwa4h4+askP31r0rOhRQuLMQ7nBW9e6B1+RkYT1V/m0SguF2
	o5p4XLBWP/OlKBngpke9zvdKDh9gql2OsMhvVF7qyT2bZD4xFKJ1yvYF8A/OwtbKwbzGin6HAiR
	QMI8l0EyiEY+mRwtklK2vqG6D6Jiqi4wPTyyaUUvDSAVBXC/IclAfAQ5RCvmQWLmCvJgDgprAfc
	c3zK0qzwQe1DZY+QspXlyaQSN/n1bAe35430tZwMgcXpjN953L1/BxAuqJBjbQufdI7jGYbcK6S
	kd7d/k0Ma8+7KvisQbkSpBzZx7tEjQz2qZWlHSfBuCokvvqdeMeuEcsNA2gx/SAq7Mf3lEsS+0m
	H3vqlZkI3nGNW5hUAiWS6WAIzN23zt7AtfvgvQjQju+7qLMNDo
X-Received: by 2002:a05:6402:1952:b0:6bb:bf76:37a0 with SMTP id
 4fb4d7f45d1cf-6bcc104d201mr7181561a12.32.1796684889874; Mon, 07 Dec 2026
 15:08:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMnMt5Z8rkRPnNwNc5VUB7zPu_Uzkjc0gHUnAPOXo1ngp0GWSw@mail.gmail.com>
 <DS4PR18MB988372AF07FE105B0F0CBC10FFB7572@DS4PR18MB988372.namprd18.prod.outlook.com>
In-Reply-To: <DS4PR18MB988372AF07FE105B0F0CBC10FFB7572@DS4PR18MB988372.namprd18.prod.outlook.com>
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 02:08:33 +0300
X-Gm-Features: Aa3M54oXEPvh6-Ac-JIafXTu9RTsUmE6mpFXlS7wdKwlp0bYFtDwnXqe5PMf1Es
Message-ID: <CAMnMt5Y=wMaaS76Wf5jD6Q0RTa-Xu6aBq+JLH=6AJi+e=n56jA@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BPATCH_3=2F4=5D_netxen=5Fnic=3A_add_DMA_barriers=2C_cachel?=
	=?UTF-8?Q?ine=2Dalign_stats=2C_and_=C2=A0fix_NAPI_rearm?=
To: "Bshara, Saeed [C]" <saeedb@amazon.com>
Cc: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I resend now v2 patch series, thanks Bshara.

=D0=BF=D0=BD, 7 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 15:02, Bsha=
ra, Saeed [C] <saeedb@amazon.com>:
>
>
>
> > -----Original Message-----
> > From: Herman Semenoff <germanaizek0@gmail.com>
> > Sent: Monday, December 7, 2026 12:39 AM
> > To: Manish Chopra <manishc@marvell.com>; Rahul Verma
> > <rahulv@marvell.com>; GR-Linux-NIC-Dev@marvell.com; Andrew Lunn
> > <andrew+netdev@lunn.ch>; David S. Miller <davem@davemloft.net>; Eric
> > Dumazet <edumazet@google.com>; Jakub Kicinski <kuba@kernel.org>; Paolo
> > Abeni <pabeni@redhat.com>; netdev@vger.kernel.org; linux-
> > kernel@vger.kernel.org
> > Subject: [EXTERNAL] [PATCH 3/4] netxen_nic: add DMA barriers, cacheline=
-
> > align stats, and  fix NAPI rearm
> >
> > Harden descriptor ordering and reduce false sharing and spurious IRQs:
> > - Use READ_ONCE() + dma_rmb() when reading device-written RX status
> >   descriptors and TX hw_consumer pointers, and dma_wmb() before writing
> >   RX/TX producer and status consumer doorbells.
> > - Separate TX and RX counters in struct netxen_adapter_stats onto
> >   distinct cache lines via ____cacheline_aligned to avoid false sharing
> >   between ndo_start_xmit() and NAPI polling.
> > - Check the return value of napi_complete_done() before rearming
> >   interrupts in netxen_nic_poll() so busy-polling does not raise extra
> >   IRQs.
> These are three different features; I think you better have separate comm=
it for each
> >
> > @@ -1799,7 +1801,8 @@ int netxen_process_cmd_ring(struct
> > netxen_adapter *adapter, int budget)
> >   return 1;
> >
> >   sw_consumer =3D tx_ring->sw_consumer;
> > - hw_consumer =3D le32_to_cpu(*(tx_ring->hw_consumer));
> > + hw_consumer =3D le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
> > + dma_rmb();
>
> dma_rmb() will be called even in case no tx completion descriptors found,=
 I believe is very common case (interrupt raised due to rx),  so maybe you =
want to optimize it a little
> >
> >   while (sw_consumer !=3D hw_consumer) {
> >   buffer =3D &tx_ring->cmd_buf_arr[sw_consumer];
> > @@ -1853,7 +1856,7 @@ int netxen_process_cmd_ring(struct
> > netxen_adapter *adapter, int budget)
> >   * There is still a possible race condition and the host could miss an
> >   * interrupt. The card has to take care of this.
> >   */
> > - hw_consumer =3D le32_to_cpu(*(tx_ring->hw_consumer));
> > + hw_consumer =3D le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
> >   done =3D (sw_consumer =3D=3D hw_consumer);
> >   spin_unlock_bh(&adapter->tx_clean_lock);
> >
> > @@ -1896,6 +1899,7 @@ netxen_post_rx_buffers(struct netxen_adapter
> > *adapter, u32 ringid,
> >
> >   if (count) {
> >   rds_ring->producer =3D producer;
> > + dma_wmb();
> >   NXWRIO(adapter, rds_ring->crb_rcv_producer,
> Not needed, writel() already orders prior writes to coherent DMA memory
> before the MMIO write. From Documentation/memory-barriers.txt:
>
>   A writeX() by a CPU thread to the peripheral will first wait for
>   the completion of all prior writes to memory either issued by, or
>   propagated to, the same thread. This ensures that writes by the
>   CPU to an outbound DMA buffer allocated by dma_alloc_coherent()
>   will be visible to a DMA engine when the CPU writes to its MMIO
>   control register to trigger the transfer.
>
>
>
