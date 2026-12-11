Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993919;
	b=12WmVf/5AbbSM6eqJJjnAlVjGska6FIz69vc6PAgaBT9dT8AmlJ3TihWKp16B0SlZusV
	 rkMosnwaGGcTYn3aTpIGihRK2HYJLgX0ZRbYrYPQ3KUTSYLEH/h0DAD6NzuY5ln8b7HDV
	 ASEsAQIKhtliJ8PgJQm2Qz+VALVIHFmR1TCTXF42BCXS/mWOZRFQ9OW2VnVkUVZokdbpt
	 PB/LKkXKd7Yn8ORV6jxSvXZUuDdABuwmDTjMj/vRWttnm9gqPEpsuXFLnWUWXsJqL6yTC
	 s8cXb+zzVf20C+CALhj3dp2h26d8kEKrhhnv0DeE9ZCq/XYybtzLJsrHaxMjps1GlIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
	b=mUmcFX45Uq5LD3IdhuZX+Zi583LcIDSq3L8iUnfg/+bAE0QnYVp6ILfg86wxgB2s5uaZ
	 Hh6C/k7lL9PCPqJHgw9FIfEqQEpoPtko8zQXeblJ/QsCaGjC0naOD7R981FdQIButBHXN
	 01i9APzKU7h4rcHvycu+1KNJFwDB+y/CVrknnk/1f2bYhGLVxjlb++13x164BNx50pCnp
	 vLJ3enr6Y9NTSqgns/9f/gvTVm10klVf0dLIeGyQdE020vjlQp6fKE25QPSuIXRGCCwMv
	 wFf9jELNVckhOnurycKTVEjgIEXv3AA1A9Z9WS/MV8N3wjtjnicrm5LYGKTvUfKYgLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNou0plG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785BE606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 785BE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNou0plG
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3ab888421so86584e87.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:58:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993917; cv=none;
        d=google.com; s=arc-20260327;
        b=ZkpoxK3etD00fCY7loL/CrIrU+Z5xy42DcXQ5XR/iCEkQCfMy30ghYX7YGWIoKYUvw
         4cAlzpj0v/2ksBL/WiN9ktTwwoZlQuwdr8yHMXCQV6xc97t0ycbn1WCx6W0SvsMUj0nI
         ODH72w9bB0Udk//LOmuJJoSM5ojOfCMIcjyl850WBEeQJl63qRvmZRSgW1ThAVAOEpPw
         lI8xTD+OdPvDjNIDSe3G6Ed3/zwv5jWK0+MoRqBKnkXo9IOApOYimqrCM3+KGuTUO/sn
         U1KyunoSkH3MnN3yHp3RrFtFWkfwocApCyoFCuICUu/AVGr0YGTZ/gIXlSI2aANIPpwB
         GE3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
        fh=PuJbbkG5kdXXpCi2PVU7hjB0uScA/jjR1IskUsQ1r28=;
        b=Q1U2lReUyMU23tIVKFcyUcUQ6HvSbTJHOw44DcjZob8MrfdWAhlltbhtAfItYXrj7t
         ftPY/ZVp60aq1Do3If4ETWMs+9JzsVOH401VYfhJmT1fm15tsERkL8r40XTc5M5ZdO62
         9cOV+QJrCYaebwgnPsckqADr+K2oTeRiiLgEN6sxfxoFzuBciXrKTAc7ffh0jgy5JfKA
         uvLNzvsnFPZGDSyAGMJbhO8vIzxnYBwYwBgGYmLtTBRqmuQ1wDS1U6gLXoF/FFgj1apV
         h7qrgWe6gJSw9BcPQKOQCeSXDBGDlwEU/jjuujenUqmI/p78UoeINV1HgTTs5kzAXedL
         dKtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993917; x=1797598717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
        b=wNou0plG0Qagxa2CytRFN4otgOjEXP59hnNFxnxv1EA+0s1Vy0hfaD0YxR64lLRfad
         fcJ8c2H9JRBPqn4Z9n7Ln6qpo4WBsEM6PXBwTLCkNCHocjvw8aZAKVP7IoELXMaWdog/
         uhkFjzXgdVhSs5HjpGMxhbohklkjP/g9HNhf+f6PAz9iDAoGUeHKKKAVh+00VmNRhXCK
         7yIbjtYPW735KfkvQF6O6eObENrG1Xk3GZ39ZU1RdkxFlZIWV0/wgDOebqORrZj7F8aK
         mF4ezO1F7hmAKmbIBkulUDW1rLISboHUFW01L84xOMRrq++kBpqizrYCUOgMIiZmW9hU
         mpJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993917; x=1797598717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
        b=l1jlIeeXKsyYqk++FM89X5SCkGlxJp8bHx2meMBOyNFh3LAe5ZyUkYLFvjqTMjyolo
         vL3SsUfa+M+zX4Fmz1GNcbJHXrxmtAE/gxGDCxSvGTOCvWg9Z/0FAREXuNFhZpdqStMF
         th5ayZo3bGW4Kl38rc3x9cXx9dm1Z2Up3mE9tBET/3mg3khVFpPmJ9/qlLwdlxT6bKpm
         zDRqmfXUpRm98qCk6I5Bl9jtZW3bTz6eClk2UHERcTomV19BMD+sr9yMf2FBrlGmNUZh
         R/LglI5ME0eBDjAvDMBSm/sGjQJmzZbEHj6T5uYCmEzCNRyg9lCgXivrOCt7q5v5P5Fa
         1Lsw==
X-Forwarded-Encrypted: i=1; AL+hErHoIaLn2X9mJbjqnNRnH4t8xTCRXIcCu6AjBZ1HqGnRXmeOGqujhdLZd0/0rOBBDZPkjPZDVqGqSTjkxZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uECsNC/KaMh9hYhVNmOoDyFPGKpnzLNcjvyX/ud6fBHxBl46QtR
	bFk7Q6dasc+IxzyuhKUhJte/QSkzGnmG0wzjtJ2lwr2J1eJKFFWiR6nZHFlf0njU7ADe0dZZNxa
	oLa63I6pMhFSUvmB28wWxzSG4cjo0srw=
X-Gm-Gg: AZFdTZdRMTLfy6PQFRawbVgdc/7I9BTNiGNndfcFeHVSyQUdizpBXrbOIRfmmWPD3aT
	me7CEl8+mzgVkyNzhhTQB8OkY31y3ZhAoGOnObCHnF+KxVpBRVJJKRq7KaQc8Kd1yoTvf5Xu+7C
	CJ2iN3JOMYkjFH1uyiNvscrvx8xtdpxESyJF4870EVmgwr/F8SCnLWCqHbXht2lqxg4YKT+mr47
	3GGZuVps7NYPp0N+SbsccFSf8Z5XqRzMb2GwxM/dfzFrXYAJfF8PRAwcecA1qQvh7d53o4X4KU3
	i+Iwgh9WBQXxBn5cO4TE1IG7M9hDxcp6MbtLQIyn303NcjzmsEym/7wQhkoKHPpA9dfj42qlbii
	BQBHuGlvhbHsEgogNQLNix/Csrbz0a2QpytKkCf7shnRNaCkX7IASv5cadWgpAEj437MFX6OFJO
	0c5+SIgn/Vhtyi+EPv5NWwnGxZlPOVNcaEdxtRsiJN6fpZA+gzT0oX/LSvbWouRX52JoZ528EuI
	xN4NDbmykl9PbeEZVKanBZZid4uxjwMGzRzlBMfRA7Q+LWRZYfma/EQ8GqHhYzttIvqq8m1
X-Received: by 2002:a05:6512:ba3:b0:5c3:9015:772f with SMTP id
 2adb3069b0e04-5c5054911e5mr740118e87.1.1796993916567; Fri, 11 Dec 2026
 04:58:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260828122444.475-1-nils.lehnen@proton.me>
In-Reply-To: <20260828122444.475-1-nils.lehnen@proton.me>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 13:58:25 +0100
X-Gm-Features: Aa3M54pnwVAPPakow2V-ciuD9B31DNaVgY5ud0e9Nl9Fh-QwihQ_larY-ZtztQ8
Message-ID: <CANiq72krV5wNHFjDwmzMGVLM7pkMYn6SoNjDfi_u=xqayz2iCw@mail.gmail.com>
Subject: Re: [PATCH] rust: of: replace `core::mem::zeroed` with `pin_init::zeroed`
To: Nils Lehnen <nils.lehnen@proton.me>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Gary Guo <gary@garyguo.net>, Boqun Feng <boqun@kernel.org>, 
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Onur Ozkan <work@onurozkan.dev>, 
	Moritz Zielke <moritz.zielke@gmail.com>, devicetree@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Aug 28, 2026 at 2:25=E2=80=AFPM Nils Lehnen <nils.lehnen@proton.me>=
 wrote:
>
> From: Benno Lossin <lossin@kernel.org>
>
> All types in `bindings` implement `Zeroable` if they can, so use
> `pin_init::zeroed` instead of relying on `unsafe` code.
>
> If this ends up not compiling in the future, something in bindgen or on
> the C side changed and is most likely incorrect.
>
> Link: https://patch.msgid.link/20250814093046.2071971-7-lossin@kernel.org
> Link: https://github.com/Rust-for-Linux/linux/issues/1189
> Signed-off-by: Benno Lossin <lossin@kernel.org>
> Signed-off-by: Nils Lehnen <nils.lehnen@proton.me>

Applied to `rust-next` -- thanks!

(I didn't hear anything, and it is fairly trivial, so I have picked
it. Please shout if you disagree.)

Cheers,
Miguel
