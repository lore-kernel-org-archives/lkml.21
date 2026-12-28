Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798484689;
	b=BYGcWgvyWDlQxi+5P/2yh3Q6eQkBHhvf9vgeBp75itVmyGr984vwrwkbTNLPpDzPFv5U
	 2UP2Bt8+KLkSFP9N9sUslojgdUUPb6vL/y7ET+0luuPcuqaU/sH7iO1CA4u3cPwENp0Jm
	 KhTbFujCaU5HMALWQ1Mh3evb5NgmnpTWd52G7brisPhFVVRw40NLgxRTBUoMLv0qmvdBO
	 BdpO+5ZSEg+rqeUJoP8fqneAnJ9PomhxszNXV2qjLe6wD1lqQQu8VqOpjFZYNhU16vpve
	 H98ngNc9uZ4Eyi6c5Pa8rsPZCaBju9nC4xTlWHzt8KSf1kVai8lRAX2qWMx8px08TWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+mFBkNVK0+1VxGSy4axot5b569pmjLGYnSaY9Y+Yo8o=;
	b=har2+Y67vqyrpwOoADdfl1er0yxRSS1fdNB5a+/Ki4WViYpsof0hbab0TvQmDCJzMh//
	 rk1zW2JiOE6qELTU4eRXashYNAzkdSMBEjI8fEAPYOG5WBhWWCwB6As+9JsLsOs6C2LYK
	 8lGAHxNWxBuCHnH+ciJyGvXStfe7MqHPdW0jvfjNyF8zeIjsDNFpSjvq3u4sYvqxIQ0SV
	 NZY//Nj41fgq4H0id3v1kC5xviigGiqHplzE+prgNJj99k5UQ3RGUX6j5iH7dMtPgOuRw
	 60K07D/dtMG4wZHU1w1MeU/6Ty+cmESZVHaaeT8wo4F1Eq6mEiI6de5vi9W46lRjnmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uhG/gcnG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC623606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC623606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhG/gcnG
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b9217a01f6so42865647b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:04:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798484688; cv=none;
        d=google.com; s=arc-20260327;
        b=kzC0NtOOyULN2koy9VyNEae1V7v9lYmvhFutisJPh2Qi818137dDVlBtK9CbtXLpDa
         nf1wIrZXo4JubrpcoTvFm0gRaf3BjUkUk4fyEnBRpNletDsN/xLEwhr20Jm++CoCddPu
         fL7aj2qywW18TorhbUuAr6YI3jG+M2vcPGBUhjRUDGVeDfeGplbDkATxxpy6gk/cLCUx
         6ZHqFbwZQWrm/S4qoTASP7jiRDR2g1MCj3Q1tDIu7M6Zvo5wa6Y5zCR6XJs8Q5clfXq0
         J95PoehHy/YDGmqY6wMD7DtGtObE89cgp+HQxWSTdjn3sONa1sQAX9jTAbjCVbhKm9to
         mrvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+mFBkNVK0+1VxGSy4axot5b569pmjLGYnSaY9Y+Yo8o=;
        fh=AS0FtwVTKrmflm8NFt7zASV2feehcazTo7ZbJgVXhLg=;
        b=hoTQ/bWV/TMUcBetFWBThvbtqBbdMXCpEgigRMsj6aAU+9nUhxEp8NEpRDQur2kliT
         FbiV4MScWgw7xMH05G7KU11tDEXkjXufegGCelkv8pdJCC3XsvBJGAk5601JArOYysNN
         4g38xBjzs1jV0ZwmRsNNyEnPDv3W88dW3UtHTfKoT3JpqW7lN3etJEdl2d8ZMTxAi7c2
         U4qBa70O1m6Sl6DRcFlgbpxhwc/S4T1NmqJj0B8giJG65IhC1qYlz2rvRxnzD6WQfDyd
         1TCppIUyaqY8SAhVj+q1tFp/8I+QZ27SAqjwGtQ5/tvNwj98aNyCC66+cnMfq42/qCC7
         1MdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798484688; x=1799089488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+mFBkNVK0+1VxGSy4axot5b569pmjLGYnSaY9Y+Yo8o=;
        b=uhG/gcnGtYOQwtPNzj4c7G8C9WdfK26ysc3kg+8WYCYj2W0cemjG6rlvJAE4t1aHw0
         7WQ3uNDjyjraXcL1HplCJ1H6DrcrttO1j/rbJUuZZ9K0V08dlCxfbN8w64HmtLHKQ7J+
         GRZtE2S1ec5pogamGtw8OtCiu4Genwo2Z8LBJCNLO8QHCGvchMaOWWfCKDQ/RlpGjDwH
         oj0+MKTKkX0dLdK617nj1aeqXW+Zs+vkbJfqjU6v8J0YMGCZPu+UbCTOPiTB7HuHcf4j
         5TJiwuwhdZAxYh2AZKDRzeg4/Qdj4U1/6xmvqWjPYSYujbQlLvmEcXuSHoNcYW87+boG
         od0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484688; x=1799089488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mFBkNVK0+1VxGSy4axot5b569pmjLGYnSaY9Y+Yo8o=;
        b=GJ7xmXS1zNXNFM88/3cPaiKAeaL9UMoeiBX5Jzj0q/lP9/NkM1pmWzdPDEbgFMpzhd
         2TixW3BOADt99dKXmKVZYRvhXL1OkUOberCepZHy0uSKuvp5rKu3Sz2IA3i/3lxq+sTh
         AFdGJers762vYKVnoEQuHbu+AwVH1bX45A34Nb5nX8wfYa0+nMeVMHlJix2wW9pwya3L
         nvVwbbiUkrWcYpEUzKR5TbhsbTDrAz+jHNQsQedWvuO/ajmiji9KXLss+yS8KvXrYav0
         km1+cAWbeBe+Cd0GRaZKTKs9v5Zw0KHB09mrZmjO6+097yFv3+AWfywo0hdlGQsWKJ/S
         7QVQ==
X-Forwarded-Encrypted: i=1; AL+hErHDOcMA5d9IOCAdbVVzhMZSkVKG2HC3Pp0r3olqR31ma0YWQ+qIeudBL0mI6lMkVbXTCLrvIBvzq+jhDoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRHdaPWJhUVZ9zkw2qsgyDBZSOsnTQbGJiQb08Yb3mddUiUbNx
	AMsQne1GnC3IrYWaw0Q4U4hqVHyejAVdfYRVKXT8PqjgcPj2fkMUTAxzB/NWKcRSrTeSjnckWeW
	ObZPS1V27ibKHewtRkuy+kq9ICxtR2NY=
X-Gm-Gg: AZFdTZfGSY1cGw0Mq59Q8q6Xox7Jd66fDx36OIjWl8MSulCzQ6I8V3DwymooQv9NMkP
	KpkB3t11ZmrCD484SnI4k2+/h/bSVxEAkh4TB6MwEzZz0VXwMUgHIObauuWQwViMe2zf6MAovkC
	RDHg/qn1M7fD6M5PpGxSoZY1f4bBlrZVs2TKE5kUHfOxkli/HfNrvVeFcqcV8o+nG8hehGQ6+67
	ToBfB90BemkLZaJe8DRiBxCH5Ni2xwdWdQyWJWkgVYT3EknGkcq/nYQPyPBn5eS2GiF2wDZuJB3
	d+r/nKzyxZKcvgMB8XJLdfrIyt3zChm2PH93gmjYLb+yiDjDQcfYt2tA84RlaFZyhm/AvzpTq3/
	JLifhRoTbvENBdWzkLFhgSMGLKs3EQi59NIlGEHoEPSfZ0kEBYbAbZyVFv13G9r2ylZf+WOou52
	7wfiz12f7CqjZkiANiJlANLDEdlCBYr6rfuAc7o21gmQKO0XU=
X-Received: by 2002:a05:690e:1207:b0:681:f1a3:91b6 with SMTP id
 956f58d0204a3-6820eb2cb45mr6769795d50.29.1798484687696; Mon, 28 Dec 2026
 11:04:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223-nvmem-size-revert-v1-1-09925cb1cbdd@collabora.com>
 <2026122413-flavored-hurt-ba39@gregkh> <20261228023558.1283886-1-sanman.pradhan@hpe.com>
In-Reply-To: <20261228023558.1283886-1-sanman.pradhan@hpe.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 11:04:36 -0800
X-Gm-Features: Aa3M54r-yIV_U_CgBBeiiLvHz7z1r9MUZKyjwX43E4nx_YEe8PNOYzG_oCazAuw
Message-ID: <CAPaKu7RKqMG49rrpunGrzHvGSO56TSX9ggJkc=An5C7+fgG5+A@mail.gmail.com>
Subject: Re: [PATCH] nvmem: core: allow reads and writes beyond the device size
To: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, Srinivas Kandagatla <srini@kernel.org>, 
	"venkat.yadlapati@yahoo.com" <venkat.yadlapati@yahoo.com>, Sasha Levin <sashal@kernel.org>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>, 
	"kernel@collabora.com" <kernel@collabora.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>, 
	Sanman Pradhan <psanman@juniper.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 6:36=E2=80=AFPM Pradhan, Sanman <sanman.pradhan@hpe=
.com> wrote:
>
> On Thu, Dec 24, 2026 at 09:56:05AM +0100, Greg Kroah-Hartman wrote:
> > On Wed, Dec 23, 2026 at 07:01:30PM +0100, Nicolas Frattaroli wrote:
> > > This reverts Commit ae35ac13e1a5 ("nvmem: core: reject reads
> > > and writes beyond the device size")
> > >
> > > The device size is not equivalent to the size of the device's
> > > address space. A 128 byte ROM with the 8th bit of the address
> > > bus always needing to be high is still a 128 byte ROM, even
> > > if it has 256 bytes of address space.
> > >
> > > By specifying that nvmem devices aren't allowed to have holes at the
> > > start of their address space, drivers such as mtk-mfg-pmdomain.c are
> > > broken.
>
> I am the author of ae35ac13e1a5. Thanks for tracking this down,
> Nicolas. You are right, and I agree with the revert.
Since this is a pure revert and fixes a regression for mtk-mfg-pmdomain,

  Reviewed-by: Chia-I Wu <olvaffe@gmail.com>

However, I want to add that the nvmem core can still have unexpected
interactions with mtk-mfg-pmdomain. For example, if I read the nvmem
via sysfs, mtk-mfg-pmdomain happily reads from offset 0.

>
> mtk-mfg-pmdomain registers config.size =3D 4 and adds its cell at offset
> 0xd8 (GF_REG_SHADER_PRESENT), so the core check rejects the read with
> -ERANGE. qcom-spmi-sdam is a second case: it registers the size of its
> data area but takes register offsets (data from 0x40, PBS triggers at
> 0xe5 and 0xe6). Dmitry reported that one on 13 Dec:
>
> https://lore.kernel.org/all/20261213-qcom-sdam-v1-1-9ccdd9237454@oss.qual=
comm.com/
>
> Both providers bound the access in their own callbacks, so neither had
> a bug before my change. I assumed config.size was the size of the
> address space a provider accepts. That does not hold for these two, and
> I did not audit the providers for it. I am sorry for the breakage.
>
> > but without the check, can't you run past the size of the device as
> > well?  Where should this be checked?
>
> Yes, a provider that does not bound the access itself can be run past
> its end, as it could before ae35ac13e1a5. I think that is best fixed in
> the provider, since only the provider knows its address space; the two
> drivers above already check it there. The sysfs file is not affected;
> it is limited by the size of the binary attribute, with or without this
> check. A check in the core would first need every provider to register
> the size of its address space. I did not do that audit, and it seems
> more than a stable fix should carry.
>
> Some background on how the check got into the core, since it explains
> the one provider I know of that depends on it.
>
> This started as a fix for sprd_efuse_read(), which read one four-byte
> block into a stack variable and then copied the caller's full length
> out of it. v1 fixed the read and also added an offset/length check in
> the sprd driver:
>
> https://lore.kernel.org/all/20260904003815.462352-1-sanman.pradhan@hpe.co=
m/
>
> Following review, v2 moved the range check to the core and split the
> series in two. v3 is the rebase that was applied:
>
> https://lore.kernel.org/all/20261130162451.341453-1-sanman.pradhan@hpe.co=
m/
>
>   1/2  ae35ac13e1a5 nvmem: core: reject reads and writes beyond the
>        device size
>   2/2  7d30099b8b78 nvmem: sprd: fix out-of-bounds read in
>        sprd_efuse_read()
>
> Patch 2 kept only the read fix and dropped the driver's own check in
> favour of patch 1.
>
> Patch 2 is not touched by the revert, and I think it should stay. It
> fixes the stack over-read on its own, and it is in 7.4 and in the
> current 7.3, 6.18, 6.12, 6.6 and 6.1 stable releases. What it loses
> with the revert is its upper bound for in-kernel callers: a request
> beyond the eFuse area would make the new loop read blocks past it. The
> old code also read an out-of-range block in that case, so this is not
> new, but I would like to close it. Once the revert is agreed I will
> send a follow-up, with Cc: stable, that puts the range check back into
> sprd_efuse_read(), as v1 had it.
>
> > No cc: stable?
>
> Yes, please. The check is in 7.4, and it was released in 7.3.11 and
> 6.18.71. 7.3 has both affected drivers; 6.18 has qcom-spmi-sdam with
> the same size registration.
>
> Two notes for stable:
>
> - In 7.3.y and 6.18.y the check is in nvmem_reg_read() and
>   nvmem_reg_write(), not in nvmem_access_locked(), so this revert will
>   not apply there as is. The commits to revert are 90c6e1a2854d
>   (7.3.y) and 938f9d89866c (6.18.y).
>
> - I think the 6.12.y, 6.6.y and 6.1.y backports of ae35ac13e1a5 are in
>   the stable queue but not in a release yet (queue-6.12, queue-6.6 and
>   queue-6.1,
>   nvmem-core-reject-reads-and-writes-beyond-the-device.patch). Could
>   they be dropped, please?
>
> Dmitry, thank you for the report and the fix. With the revert it should
> no longer be needed for the regression; I will leave it to you and
> Srini whether to still take it.
>
> Acked-by: Sanman Pradhan <psanman@juniper.net>
>
> Thank you.
>
> Regards,
> Sanman Pradhan
