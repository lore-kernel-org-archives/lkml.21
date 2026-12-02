Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226640;
	b=C0aZoA1pOjGTh1yXoHIgX2tFLT49pXZWx+u43F/rB9ZX/OFK4p0nh+aQjjlUjsKvYpk2
	 bfz8Ag3NzkDuMEUy26hxrNfQD+wonY8fE6kJXpAx3NGRIrX+IPAWiyFPbzp9lDM6YtKsG
	 apz/WB4tfCplWQe2okCuzxZhkBsb3VRj3+lqOoTp5wZs76nIKnIHpSgy6m4luq3/ABdkS
	 z7AFjH1ViHyPzOeJaREDQLRpoMDmEvorc6/rQbv2KNwoA7PU8ra24XyNhdyjx0TNBy5im
	 TUhCSTD4r0Ft7bAIACV63St9hYydeHl1WswYPd3AoU+VK/QpSWJDy0ntqm+vc4utFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226640;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1XZI8O6VVnhBjDzA1OXE8m5cSfsGm1Z/3Cj9JtMSuzc=;
	b=U3GTuELQOXrmvsZGLWU6ID6DU6/laUG35qvhm2GLThoiYTiuEBgqyFWIC39O8WzC0yyw
	 M+QP+AClF+QksQbdpLFyWgrSjMzmOhaHzwRGt0uIhCkcBDrEW3vut9wH4ueJ+giGumJJf
	 AlpWHDBa6Qb9ZnqVzx7eno9urIvBuEQJpsb5XIzGF/YoST9S5Rw2t8F6Jycb1XhRgE2zu
	 tyIqwUwaL+7iaJp1WhRV2/lBcivyCj3rmQfdqE6oT4GavbSlgGnF4yLUeQ3E1ga+kBkgZ
	 D+RNGEqKVTdTkOUohqwQRuKjFZAQIsMHRLMFeBmlxS0SOmZigr0Z2k8Tm61FT343QKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TPsmUlZK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qckFrMUA;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F42D606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F42D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TPsmUlZK;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qckFrMUA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796226639;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1XZI8O6VVnhBjDzA1OXE8m5cSfsGm1Z/3Cj9JtMSuzc=;
	b=TPsmUlZKrJjoZxLAlX6UbPlqabdldwticwgRlWY4KnHBBsi4R6WsReR7zDIxjYt3LgeLJh
	bkZka4bA1xZRrtNm9kA593i1cqhrFqR3abajfITVcJXac70oDsVGzSFFhYzcpcGA914ees
	JOXcHt1qDsCW0fYKsYbvX1eZqJl5/gA=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-711-cMDVCCmIMjuPpH8x8IGmjA-1; Wed, 2 Dec 2026 15:50:37 +0000
X-MC-Unique: cMDVCCmIMjuPpH8x8IGmjA-1
X-Mimecast-MFC-AGG-ID: cMDVCCmIMjuPpH8x8IGmjA_1796226636
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso7703623f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796226636; x=1796831436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XZI8O6VVnhBjDzA1OXE8m5cSfsGm1Z/3Cj9JtMSuzc=;
        b=qckFrMUAKjx9MKi11BUKheOEcVk/NHESPx6bGorupRsgqFzfMV7/Yu5X4dDEit8lN/
         moJ9KEwIunnNxoCY9PJdxDdTI7CGM10+5641Mwyjhf8erUKdDS6kD0Wx/93BKGPD4uys
         519xJnTXz6wGURzCrji1CGUS2WqiQVzqM/aLcGJc5+zowkPZqZG3cKd7ifP62VhX2JUB
         rsd8mRhy9uVxBRO3aJVRssMmpWO8K8kQJS5u3PfCMWRSHwO8tiSyAzm0hoWWME3eW58F
         0jY7COnhfH0ECYIQm3EXmnJ7KFjx6z+glroZA/I9QdzzwXSOjyt9PKP7TMqPAKjzrgMj
         /86Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226636; x=1796831436;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1XZI8O6VVnhBjDzA1OXE8m5cSfsGm1Z/3Cj9JtMSuzc=;
        b=QJq4yiRJRkQVVeTUqrSbX/8hPaI9D4laW/vdTP0f/L13M+R0Lopb9johcOpTVNfNML
         JNmhBMyzPBA4PMRBWAL0ckHs1S2YIcmW3Jn8IupkuXMaKTOoNEwKEjgy8UevcnvMfkoE
         JfmacL4gXEnZH1FoIQpBPGgPo8p0b7C+znpnzZzzJS1seGYXh/n+HpkKVcPiMAdQSRDK
         cDOi6c6J36V9KHM8KERfibj011LjBibNwXDBXA+STLhpsHP2LqLjcc77PKs7T1PFLRP1
         +ZJV29vXETFVgwOMcs4ywHclT6UR2rEBjtbn2Wye3Mps5tygKRbISS1YE/ndOavKgVD3
         2t8Q==
X-Forwarded-Encrypted: i=1; AL+hErFqmESxz8wTwB1vc59de4e4YFP0Ozz+itlBH64BvU2iHriBzv1yC8RGPsyLOvrfhG1JX57Fba8DqBt2q+4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/71Ky/AsMLl5i+SHDrFyAlNHnUZ2sgaY71RJRqfFw+piAi/nKh
	9io8D+xdHtXKiIJ8ZS6h+SxPMjXm2kzCACBApFK854DjrLKlmPr3tns5gdvM7mCp8AOBQ+ZDUX6
	kFBAMJSSKoc440AFqcEyWnI6d1DDiJntoqOP6rMj/reMNhq6J0XNPSx9fRrPVAUqa8w==
X-Gm-Gg: AZFdTZdvXXESkRJC5eOyvX1LDsQrH22Da/Y4mOzlDaQ6/bdfifHC4LB57tHEjPkM893
	kmLLggdkh2dixAK/a0220w8bnjLvt3TyJEJHtmpbXJG2urhdacL528bcfn6K5vLTt2UqXlLtXIh
	c0IAHr/6sSD6O+uz/ujlOhTXZ3SME1X6bTGHtmtGljwiqfBXFKlFg4oRuzL08WLfPbEQTwlEaOo
	RnJMuiV6l7pEH91Y8I34U2+hjnfEVApKme5Mxl7ulrNAYsZUqw2Y+Ud0Ygc9NINfa6qZAEaqTaT
	Ikp4PFUm2KMeEEFtxnoZoh+kFIFGXihHThrzJ5de2mklMIRgI9jkZ786MIeOuQY8gh+2mtpQsJ0
	G7p/BiNJNmCvpQDMkXZSx2MhA9qPTzz0ScEm74W0ml6jVdGPXHhp/oENkmUvGEqPBvxvRh4Ys3Z
	ssEenm/Va2jyJ5fBtX3P7uWAM7PE9iuMSQ6WH0CXqF0yg=
X-Received: by 2002:a05:6000:4807:b0:490:39ba:4359 with SMTP id ffacd0b85a97d-4abb19c16f4mr67733222f8f.23.1796226635665;
        Wed, 02 Dec 2026 07:50:35 -0800 (PST)
X-Received: by 2002:a05:6000:4807:b0:490:39ba:4359 with SMTP id ffacd0b85a97d-4abb19c16f4mr67733194f8f.23.1796226635183;
        Wed, 02 Dec 2026 07:50:35 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm65011049f8f.35.2026.12.02.07.50.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:50:34 -0800 (PST)
Message-ID: <049b4904-e631-42e4-9860-0d3ef88a4a77@redhat.com>
Date: Wed, 2 Dec 2026 16:50:33 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND] l2tp: panic in l2tp_tunnel_get_session via
 xfrm_trans_reinject (Ubuntu 6.8.0-149)
To: "Kimon (Kimon Zagkouris)" <kimon.zagkouris@e-technostar.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "jchapman@katalix.com" <jchapman@katalix.com>,
 "tparkin@katalix.com" <tparkin@katalix.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <TYUPR04MB6962273762EAD6DC85742F6AD74C2@TYUPR04MB6962.apcprd04.prod.outlook.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <TYUPR04MB6962273762EAD6DC85742F6AD74C2@TYUPR04MB6962.apcprd04.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 13:21, Kimon (Kimon Zagkouris) wrote:
> I hit a kernel panic in the L2TP receive path on an Ubuntu 22.04 HWE
> kernel (6.8.0-149-generic, package 6.8.0-149.149~22.04.1). This is a
> distribution kernel, not mainline. I have not tested a mainline kernel.

You should either reproduce the issue on a vanilla kernel, or report it
to ubuntu/canonical.

In either case you should decode the backtrace - see
scripts/decode_stacktrace.sh

/P
