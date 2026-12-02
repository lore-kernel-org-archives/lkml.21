Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223382;
	b=zUIWMK+eWrCCt4Uhrd/+Zvt6kxVXWBfvpoCUbpLbdf3C0ow21RkyDqFD3JvmzkweCenb
	 O6N7GAGtVMf+dUvqxF+pjN6UyrhPC9lZARD6MY9XgP9JMYi6I6YVn/vXlOedZugM4wFnq
	 ZCNmUz58Bbdds5djLkgTa0BDmDYEYYjzVCifjwX1GvOm2yx5+z/QpZ3O2+bH9YDBsuYz/
	 7bvndLXosMYa3Rpt67awZEbcHFhuBHIwWH8rsxuxHmpbSG0yOd1R1p+T8MCtcd6ahvh/9
	 pagtmfWVL90Aht5qq3GC6tJwQHHbbxxcuBXETGUTqquSkU7By7co0QRe8ZbC1gBUDsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223382;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=vtbexYGe+aDvlDhZBqx0tterUxns9XTGj2rpI9dBUo8=;
	b=virBK8vdX78HOfKC3bIpJVXiMfgOPY6vciuQluLi5xLNYOIZA2b2/r+k8Ed//hleDYUk
	 VyQpnZNDXPHF4hT8/73pAwBSeQnZAjCj06E0R+YVTUFBK15V5eFSzpXf67z2ozo6A45Ub
	 DPsLft9bt29e3RRsdCIZew3lqP/u3qwLcyZCATdauwmg5grMriXkiaCqKIMkz/KN6rM1E
	 ogBWxtVZGqQrLMBHAbtEDvIrMERymjqoJdlimmIIT9QwG4WfUYfS7Daa+MDKFrowcS2zw
	 Pqz3g7Y6RSVj7lZAcrv4UmcbtaPiqGikC66YzId4ouqFKEHUsa/oYDADWvnM6/2lulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfaGvVJF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E9A606A322;
	Wed,  2 Dec 2026 14:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfaGvVJF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031361F0092C;
	Wed,  2 Dec 2026 14:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223381;
	bh=vtbexYGe+aDvlDhZBqx0tterUxns9XTGj2rpI9dBUo8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NfaGvVJF1b7LEaBqTxfr+Xkxt4obChnE83hxZMkLnAdb3UdIHkaJClNxEtvDTI/IE
	 bUCIl945jhTQiICknWvYWEu5ZMs47kzrq/oGOysOl/ZwcGl1dSMSxwxYgdlhTuchfo
	 r3amNRZ0wx/X3XC+Ym+B4zq4KDOn+dwh04M1wmEcjd+6gA9svw5XFk05eSyQbjAr3M
	 Jo3CAUAx2jS3dd7BHNvsnEdj4MDBZTit5OX0S84neEiX5oIL6xisuY7/Ln9nW6DgCX
	 dP+srQGjRGpOUoeiKRJ8mvDmgn390E7GPb9o59yOk0KTosPYzcMuanfAEBBTxzXZXH
	 334xyYn/Ou3pg==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Nhat Tran <nhat.tranminhk2@gmail.com>
Cc: Biju Das <biju.das.jz@bp.renesas.com>, 
 Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, 
 mfd@lists.linux.dev, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261126062307.53943-1-nhat.tranminhk2@gmail.com>
References: <20261126062307.53943-1-nhat.tranminhk2@gmail.com>
Subject: Re: (subset) [PATCH] mfd: rz-mtu3: Fix MTU5 timer start register
 offset
Message-Id: <179622337813.72698.15681853847342484659.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:56:18 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Thu, 26 Nov 2026 13:23:07 +0700, Nhat Tran wrote:
> rz_mtu3_get_tstr_offset() returns RZ_MTU3_TSTR for MTU5, which is the
> index of TSTR in rz_mtu3_8bit_ch_reg_offs[], not a register offset.
> rz_mtu3_start_stop_ch() and rz_mtu3_is_enabled() pass the result to the
> shared register helpers, which add it to the MMIO base directly. For
> MTU5 they therefore access offset 0x002, which is TMDR1 of MTU3, instead
> of TSTR at offset 0xab4.
> 
> [...]

Applied, thanks!

[1/1] mfd: rz-mtu3: Fix MTU5 timer start register offset
      https://git.kernel.org/lee/mfd/c/861667e0b2f9

--
Lee Jones [李琼斯]

