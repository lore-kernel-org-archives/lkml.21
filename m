Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796926319;
	b=E0rOjTR08VzrFtdfopxxOEDGbRaEyDkvM6xrlLqKO9kM4Bl0j41to/8kLFwLI5xtJDae
	 er4fw3oO4Q6UFhzs+W6mEwchVWKifShC/NVSBTSki9idJuTonTWWQ05DtvyPwcq8n81kV
	 3AUEwk8CdjooXLk69Ja7teQuTwPXRHyHNsXMeqrKvR9slCm91ZfoF8k2xOXUxDFxhi2uR
	 iQ0T0m8O7g3IsaSB6QNBa45iYaPU13GPJoQVNKq5r77FPY+RkzQnyl++5TRZg/A6vwTPn
	 Lyj6qtV00Mz5AA9G/aJZLaTUtL2waVnMdGYFeDxUFm7UxlDQLWt4oLeyrnRU52tlxXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926319;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
	b=SYS+QaHBvN2eBaycwB9f+o5oD8Xvt2b/2I/IjADbp+Wfti6AMUljvoZCOnVv3FQZWXU1
	 R6jST/UKREKJUJCbXBiMTg0O3Nd0YLnvTZsy8PMu/RJIdtnyJv0R7xH1+hUYfyZWGPW5G
	 D5nECaCP/SLOo2ryzF8cPhKSDTDoZ01W4lWmR0moD25UjTWV88giSNS4JRhHh3JXw9RIu
	 YAtruwmReEtg+zm+xKBLMEbftGU0XYGXNc5lII5TS7+rQKvqvyp2vmJsUPNOnobBTIYLM
	 KvbJrN9QSK2UzNAuvmhmf5/fHcqaKWgtHHlrQQ3n17v1Kr4e1WVMSan5THSAo6p3ZUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L976UbAn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pluKpo8F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF378606A684
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF378606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L976UbAn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pluKpo8F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796926315;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
	b=L976UbAnFwfviCtmGwcefYS4jCalAdgUVMkqZFMXkosxYS+618gU6Px8eOUI7AYNIGSo4t
	tZ7E/NR1uzxF6oGXNjawjZ3Cb8cRCpOFZCKnlTEH1znMeS1lZBfYXWsPL40WdpUaVN9LVn
	fn+LqQjdOTVUbAdnWvTU2jAj5hRzFZ4=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-198-ZxW6K-6qOnaqH49vO3JAYA-1; Thu, 10 Dec 2026 18:11:54 +0000
X-MC-Unique: ZxW6K-6qOnaqH49vO3JAYA-1
X-Mimecast-MFC-AGG-ID: ZxW6K-6qOnaqH49vO3JAYA_1796926313
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c35aa6b124so180939e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:11:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796926312; cv=none;
        d=google.com; s=arc-20260327;
        b=FiBTXa9hVZf058g+VtYNGE+tLWgwL/YlMylwKlJNJ25XG7Sd/tX6sxRitDq0ioSa5j
         P66nzsdvmkR5VUne+dOYcQmmGpQKK1Zh7FjKA/GHLLGoak952Kkxn9lG97R0OUkmNtc4
         rT/8k/VEl46/eOHjPhWmiSHlsTx3gdkQtuty/jg8oA+OP1t1Y2QjmyeTvt2B/KYBvKCA
         yh6WGc7K2/RMJHkXDlBdNNy7cwHgFlfZiHUJeuu7nczuqK2LiqPNXOSh7ZgbTvd/22xE
         6TPZMlzuSw4Y7cnT3btUXlJGQQfCVyIT/mk5bqpqjz3wWEUaRASlzgtXqDdPTXGUxcwZ
         HIJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
        fh=CANQ5I483hvAm3b5/zuflXcXmRLvC7BSqZFyKWuxYjY=;
        b=nNbOOHuIo4MuUrgTKTORDW04SqdJJijliOIUo8VOoo/EKejPEs0QpLEnKI04Nvw5JN
         Ln8U1YSED/9GIyJer2F2EAeFY623aF0NVNed8+/75KSCvpWoNzSO1YNrl4k8ph/Eo3fo
         rFgx4Ni5Zq0ubGtxURFVelER5DmUApro9lI5emtHNZAWIpn8jR0jbbysb2HljGjygJQV
         GJBIjXNYEUpMzILjHWdzW5fcTbaJ6ltKiBh1R2wTWG0A63/racDsNNCPZkMOLSaTezoq
         imm/Xr1ydlwxIdyj4DhqhTyRQEfrYV2eQgxHZJfW96DnOWjwAX0F/nOI7y381YG1RKGP
         2rOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796926312; x=1797531112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
        b=pluKpo8F4N0u0uJPDZM2dmUP92o8iIXtKrNy4jiERVzDFAC9//1Pss4GkewEh4lFXc
         TyRDszMCluL2oV2hRkpAnhomWhTgI7l7ZHp7+sJg8/Q0cv2SdGV4kbUDuTQDLWmFMPe7
         30Eycfgfp9g+f4KHnwNNcHmURxzjwlHl4nPeLRX6yvrGzhoJvqqxGNkh6M610fRCa8KM
         iO0vBt/JmA7LREqERX/0HJjP71I4EgGByjEXzGTVC8njHwiqr6jT9P8AmU7ldwpWqRhV
         6Z4za/7kYqmwWS07PDdewzZTN/CIxriZw9gKAGcWNSXGchU54GDVyLhU74nHUQ7y+cxZ
         04iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926312; x=1797531112;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
        b=vC4h4POBYtyKSzJRUDpMM8L7EZC3d0Ct7vrAszWTrasYPxDCQ5Sfsb0fk5qyBMT4NF
         gnxsv2c0pfMYeuiXp0o14zJroSJGbohWDEJzVQtcfymWCQGa5/94VtZIUtIgVgJhkwFg
         pvD/wG2z3uKYMbLqskMwUbmcsCgnpNWfrDlUzzFZErFj8dBE6xeGA41VN5cfw5vW3iFS
         Sb/oTfIr+1FlMix1L50GG8X4x92HIffLmDncg0LSg4IDvlpp5uLOonQGcOT5J+GBuVhG
         D/tjbWGmh0gwDkiel9xAkhmo84I5JmM4mVBmWQQWfiy3xylEeUgQ8bBro6OaG2gnC6SF
         T9bQ==
X-Forwarded-Encrypted: i=1; AL+hErHiipAoM1o4jvDdrLEctWHGzmY3mq94gr9iSM4dZgsyVB3d41YXCbd17qw8LuiYqPn6Dms4MbP0Q+ueT0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYkMNhbXNWjtrdFyk0IRkOJxojFlAzyVUve69hDzMj9+pqTBEU
	dapskBVKcUhsB4ZIwQ/kgtRPoxqOMMcq3IVtrPY6XOkzq2NSdcelk45l9VDRk4QNS8BhzaLKTXV
	tyqZYTq/NQEJiIODrazMaU4JjvtS58c5T6TnntTsg1rt5abOE49N685EQP3usa8Od8cPEIf6RMO
	BIZh96d5wUjcW5PPx0EqrezU4XAzfUS4InGX+4NM5j
X-Gm-Gg: AZFdTZe2DYNsDnzbhZlVugcPf9BKaXDKYPFcQGiqxfAYhxMU2622uWSgh45UN1ipuvq
	0+vX1PX/vYifUPtv2SUKrNJdIjTsWvg3EB2z0EU+pEOlJpsDFDxRO20BJlzqROeBa3hrtbmissG
	bHT5qrk35tfQ0+PupzswsyA0gFWZ0512eivk6hiyb3Zy6BoUwaTtFIp6wb
X-Received: by 2002:a05:6512:6ca:b0:5c3:a850:b957 with SMTP id 2adb3069b0e04-5c50552e3fcmr17046e87.5.1796926312583;
        Thu, 10 Dec 2026 10:11:52 -0800 (PST)
X-Received: by 2002:a05:6512:6ca:b0:5c3:a850:b957 with SMTP id
 2adb3069b0e04-5c50552e3fcmr17034e87.5.1796926312129; Thu, 10 Dec 2026
 10:11:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-7-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-7-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:11:40 +0100
X-Gm-Features: Aa3M54rN2BXhGR04Nz2ROvc7xUk2kHLsBgilfq2rSI-u8v4JgHSpzRQpjiFStgc
Message-ID: <CALE0LRsmR+dk2W4zh+ry-c-Mp7_dU=JyOButpUsRNrhBW6Uu-A@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] arm64: dts: s32n79: route the NETC IEP18 MSIs to
 the MRU
To: ghennadi.procopciuc@oss.nxp.com
Cc: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, echanude@redhat.com, aruizrui@redhat.com, 
	Radu Rendec <radu@rendec.net>, clizzi@redhat.com, NXP S32 Linux Team <s32@nxp.com>, 
	linux-kernel@vger.kernel.org, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ghennadi,

Thank you for the patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> On S32N79, a hardware erratum prevents the MSI writes of the NETC
> endpoints from being translated by the GIC ITS, so their interrupts never
> fire.
>
> Replace the msi-map of the NETC IEP18 bus, which points to the ITS, with
> an msi-parent that points to the MRU MSI controller. The MRU does not use
> the requester ID, so no RID translation is needed. msi-parent also lets
> fw_devlink order the probe of the host bridge after the MRU, which it
> does not do for msi-map. The iommu-map is kept, because the MRU driver
> maps the mailbox pages through the SMMU.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

I tested this on S32N79-RDB with all the series applied. I locally
enabled the NETC IEP18 node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>

> ---
>  arch/arm64/boot/dts/freescale/s32n79.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/=
dts/freescale/s32n79.dtsi
> index 7d36c19d1f0e..d7f869d4cc17 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
> +++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
> @@ -234,7 +234,7 @@ netc_iep18: pcie@241200000 {
>                         device_type =3D "pci";
>                         bus-range =3D <0x0 0x0>;
>                         iommu-map =3D <0x0 &smmu 0xc0000 0x100>;
> -                       msi-map =3D <0x0 &its 0xc0000 0x100>;
> +                       msi-parent =3D <&mru_msi>;
>                         dma-coherent;
>                         status =3D "disabled";
>
>
> --
> 2.43.0
>
>
