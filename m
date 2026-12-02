Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796198659;
	b=ROk3P9gzaH2zFyt1I0sM3NXQPCM3gQn/jYG1aSLuJiwCjkaW+TkjZTKXHUqNX87AiJoc
	 VZIi6h2407afx/KVYHUPqFRiIl4RvLFV/AHU4BYhK19FFeZ7/SG+J/+LobgnDfwE/b2X0
	 1mb1CmVZdmEbvV0FLsCfNN3IzzDk0CspjPqULrrGseCrs6b7+vtdD/EjeBOBsTv5CMlHo
	 /+j+MLLPN4edko8OKr5YWMaUSX9o1SZkgfH4yjkTpv5sbWnSSdbsrAF9u7ZW5zJSz9hKd
	 GkTfDJAc6w3ODxklfR8pxx+xOm8/ArvlObxxXPGqnpoJ+pHgTAnykMQjx0kSmWNPe7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eKZprdIVphFlQPT9oNvbiPc1V3TaaPwEWXTs0aNqWwo=;
	b=0xqNW7kB0jm/sySiMCptJS2Z66C6K7WriksRqvyEet4jQvnZtT5uMkBqwVsOysS6c7By
	 hOorMmXNO6a8s3Ji+c2gOThOxpvpZuCAB0BmpOitSztZEoVujvPsVlRwj3BCGwO3EACnT
	 eYXKq7K3ERDMtgTOXDNBLgoXFlPO81lOCOTk6j+h5DWWfF7uKrYdGvav7Yv+yKWtwX3H8
	 IfKPgZODPJ1suWIw9zG0a8zphQ512vPR6uW6bZ6Xkx2dOtyyJg5mQA+zi52haPsEy0bpB
	 O7lB0J9SPOTt+DSLayMNQSuUf+x1PCyXjJvYRSKTuPElbCPy+ChdAcVahTeD3fovM3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DtFy1kJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D4C606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D4C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DtFy1kJ
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso100466366b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:04:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796198657; cv=none;
        d=google.com; s=arc-20260327;
        b=B1MkJWNj4xxq55FFT7dj+JHev0WGgAryJxRdEjuOf+YtdJcTmVVBYBll6Hvf9wyzUc
         QJOThdyEwmsymYnvu6B1sJempwZ90GShRP4fqm92McQGTj8N8ST4p1Ui/f8mAS7/9SlP
         ETgXPrSyXy50bB4kPinGal/RSYCkefRSGv2TGnVdE9U/axFcjN9lsaYoqJxKNSipzgqT
         PluEk69wQwpDVmsylSpkAsYmoJDuovwt1Iumy2FJ6yHEb88+g0iVwz6kfogQH0rDn5bO
         tR6+eWuaCPPTEDFW0bhbpsZ4+C9+d5pWJ6jWDE9ci5W2fq69U/bSBzRy3TUNYlLRSCL4
         xEHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eKZprdIVphFlQPT9oNvbiPc1V3TaaPwEWXTs0aNqWwo=;
        fh=iqD7g7naj3SoK9u19JU2xk31s7CMCfNGjingVLaQYE4=;
        b=GmjLb9TFD9PAPqkLvVvZ7U3XKzVaBI/wFV4oy+hX4xkNjxlg7WyAF5SdsrZnEGHprW
         d8FExQwRhc8ec6Vx1nlliimXMIuabilvv29oWmtOdSZBLiJLNy5Cs+HC/xS3gopXZHXM
         Qo5/J4+IvRkZO/AkBM9Dg/OYOR4vAKN+2hj1wjvQhP4yaHSF0W/n6BKlCCyxJT2+JJ5L
         uWiPXAJpU2FxKsSSvA8hx796NjgyB9PKKrEN/IIH9TxzVczjOvdKcg2V6Y5HGGM7G1aM
         ToS0xtMAVh8LPE05bZtsE8tsdxaS4Ujb/Ag//v0fnRHIUi5LV66lZDrg94CtJFR01B7v
         0Vfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796198657; x=1796803457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eKZprdIVphFlQPT9oNvbiPc1V3TaaPwEWXTs0aNqWwo=;
        b=0DtFy1kJk7txnsTLxoveaavqJtQmItZITCOBJfEYdPp9T7IUDAv/rur3lxnQcvYHkS
         3LNKl6e/wog9KaJj4Zj7YmFo+T+4RB9L2DsS/E3oMcI1yR81mGImVBIusqNWg+R6wmry
         d3Wp5xoYSUan7vSInZEvgSX8gHjv/wmIQoeZUuFjAM8HH/HacR0nMo/rnw8OEu5Rdztj
         osI+66ELRfjRynnTPeG6RabOZ7ztfjr9MYmeuYgPCVaJMAfjm+75iCh3QIppR4LngFwn
         fcfKTLlA7v2hFejHcFEbTrkSgyReMalDQ5Rzq/qTGR0hix+h8nkK720zeLfXCg7UVraV
         k0+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198657; x=1796803457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eKZprdIVphFlQPT9oNvbiPc1V3TaaPwEWXTs0aNqWwo=;
        b=o0DjCxy+IWdP98pkk7Fqtzp3iUxf9zLllnSb35Q9Zppb0nWLFI96U/7cIGISxlRrtJ
         TeP3Uc07mlKMrOUPMnxhADLoDMPEV7POeLUpyvI1ZtNVLPLqPn2LJPm6ozm/ud0LfmuZ
         tSUiyhFlU+rZ7sM5DJGhKNDu3c4/KUF4/eUTFaBqkxPcbo2PjA0fDXVEWv9SeykeHfYn
         O0xeER57ctAKjqfLXVxdnc3ie4GdTPmk3gysabLzg3BL/6DbceOOlpTJsGaeLu6U6CwW
         d8WRYec+96bNNRlAFd/UXRl7Vc6YMOJK8lWaHKg3t1zkeT0gqAnYC4UyCmXas3QW3Q1o
         BtEw==
X-Forwarded-Encrypted: i=1; AL+hErH9k0NRbVJynu4hAlFXSN/PGdHSgHlHMy6lilUFHrcS1yNVuvkTK5VzwcvuLu5aVXQPbAmVmq2m2m9+v50=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1TXnSGJnr0r3zjsSgn+z5lDl/jTrPbLyVwzsu+SVzEvYJBxIZ
	5Mm/kMcz8jITbgqnqJsDARnHkb+5Sgev5vL3MiD7dxgtPOnroM2Q6Xyz+DjzFemuxISF4gMC2Qq
	3BnbEGCcwEjwuPSMjTnWRE/fWxQ+QHFs=
X-Gm-Gg: AZFdTZe8ye+zucUAq0Dgyr1jaP0DwOqaFQH7nsyT1VqLlsZfkFXxLINvRRLofdZsO6a
	V+ZaE+Yk8qvZk43u8pFyeUpxig0z2DQXVebkwnwy+962X18q6T4CY+BQYGjy2E1C5/uJvacCQsY
	ER1z/80M8qSV3Rp/gNOPd0t2a614y0KssrjgMg2IVW0gB1VLFLpxaSI5VXQcpCbIRRyqIJcqqf8
	jEq+0LuTB99bwDrUHwG3efPeoVTEz2lyLO97QfI4lQZWzmw+Fzix7zajEfHlv7nzpzbr1UWQraR
	nvSCxgOIklYATkyIwF3YFpJANJJ7zSPK2PN3Gl/R/ea6qlLe1gOm1QzLa8NfjcY6k+8m0oWMzoV
	zMy/kbMzAUepaAc3VwKiaicBTJ0oRTyl5kNcDuiKkR4Z+6A1gKv/v5AvT
X-Received: by 2002:a17:907:7b85:b0:c51:86f0:ae2a with SMTP id
 a640c23a62f3a-c5186f0b021mr2215786766b.3.1796198657409; Wed, 02 Dec 2026
 00:04:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127004822.8536-1-shindeswapnil028@gmail.com>
 <20261127083729.7030-1-shindeswapnil028@gmail.com> <785613e4-0412-4292-83d9-87f8ecd12579@RTKEXHMBS06.realtek.com.tw>
 <CAJEWX79QX5VPS5pwg7dc52F03fr+u_R-AuE5M8p3S=eW1G2fBQ@mail.gmail.com> <bc00453adf884bd8b07e95d20d3c8aa1@realtek.com>
In-Reply-To: <bc00453adf884bd8b07e95d20d3c8aa1@realtek.com>
From: =?UTF-8?B?6qeBU3dhcG5pbCBTaGluZGXqp4I=?= <shindeswapnil028@gmail.com>
Date: Wed, 2 Dec 2026 13:34:04 +0530
X-Gm-Features: Aa3M54rUOPXij-RFHHkfxwALGqC5BrzB8yKHLYx9Uzegp4KBp1zf3D_2FeYTMYY
Message-ID: <CAJEWX792bHEmYHK3Me7inDSfrPyNOWXTmaPzL+O4rV06jzjbcw@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: rtw88: pci: Enter IPS before PCI_D3hot on shutdown
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "kvalo@kernel.org" <kvalo@kernel.org>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

Thank you for dropping the patch from rtw-next and for all your help
and guidance throughout this investigation. I really appreciate the
time you took to review it and share your suggestions.

Just a quick update: I've now submitted the standalone btusb.c v2
patch to linux-bluetooth, so the Bluetooth fix can be handled in its
own subsystem without changes to rtw88.

No need to reply. I just wanted to thank you again for your help.

Best regards,
Swapnil


On Wed, 2 Dec 2026 at 06:02, Ping-Ke Shih <pkshih@realtek.com> wrote:
>
> =EA=A7=81Swapnil Shinde=EA=A7=82 <shindeswapnil028@gmail.com> wrote:
>
> > I leave it completely up to your judgment whether 28f426f4ef94 is still
> > worth keeping in rtw-next for general rtw88 PCI shutdown cleanliness or
> > better dropped so rtw88 stays untouched on RTL8723DE.
>
> Thanks for the note.
>
> Dropped.
>
> Force update rtw-next, and add tag rtw-next-2026-12-02-drop-shutdown-ips
> as a backup.
>
> Ping-Ke
>
