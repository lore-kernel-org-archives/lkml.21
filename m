Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797732402;
	b=pk16QXcwI47BejxI0BCyiIbG0iUHeKsl4P0Xt1oXpG7Hpws/6dsWPNU+UyFVlSXH5VLe
	 O86wKTmkTRdAaNtF3ArTdh/guLmr5RTpvSej2Q1j21gLwSQBRyhtn2GdbqZJklbmwrCjN
	 bqf46lkOzNPVyUDOiWn5fzKLsp9sLkaHbNJBq5VBYu4DW0ebRbmppHXnaB5Dum3xniJGv
	 OxqZzEKTivxLpV/xSj71yirDihbDPE4stdLpn3G8X+zyda6Me2yMkHGnafVSkEN+u/F0W
	 CfGHl/72mG1onjjI1P9Z+U496lvASe45V65UQzbcS7JmVLCANPLma2XcZAlSo30QpOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
	b=cm1lkgr77EQefEnE5/gS2ktzz5Ev2sVYMZP7N8mMPC0OCSctMn1fU0tE37yNTPRP7bcO
	 NmgH7/RhR/yq/ngIstktSKNBscMtoznBsyZ+W97Rc+ecQQELq4TliSRvhxzKAeSRk0h26
	 iK5aDCH+cTKkZHa8eIESIFY0on9lRyVLNhEmbbl8uzBzPWtVvh3iKVC/WLWfna28W3vNG
	 U0MfMXqKCNZXYypMDjsM0fBhRLrgnbwybNINgE4iR5TGgZ+FHyLRegSU23BiOmSBvFiOq
	 NRlOx90FsUkpzddSF2JXndW6gfqNobxFDt3gv/509LHOuffX/dhEg0BmRtLbMS2dLtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZMSBTR6;
	arc=fail smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46879606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46879606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZMSBTR6
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7f2d4fe24so7303377b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:06:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797732401; cv=none;
        d=google.com; s=arc-20260327;
        b=XG7DfgV8izOlEYFt+QxWp/m20nPb17jRzpSMbdGlOnAq2tR9q5yYOsKUx3PqeUyKvV
         dLTmm1RHmBSLWnLtABoE7PTHhHpLo+ZhfMIURldZ1Ty/JDU4VTWnbkgp/M4vRzc5jpjP
         FXZdkUlPRIL7K4lwpO2aTIbpg/rcAQC6mgTd0zFOKzSBX3Y7U2wicgOnBdgacpiPqQU3
         df1IuoeOP0Nkh3U9hU0eTrBv+oYwCIyOCEIeO6dKU8YNXamtw3yWAidRo5nmGhdWcFPr
         06vGHOFcmI2aYOyfVNNqvRPtC6ZpwrNscJvPwXCfrLLGKQu00vlSQkZ89y9YFKLxk5P9
         L+FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
        fh=a4xsyTG/t+4+geZMlI4g6zRgrQp3x0oMZgV/MMmuxb8=;
        b=Zxa7IsDFrEzVBBm6tuoiKMfBbBlMWVtsOQoq+q+E7+/heNs13vLlbVKRu0Fr+r9cgs
         7V/1meEEz8DeS4oV4BnzqgrAjc3kXQ8/8s72L5zRj95wMf3I2jjeG6AeYs7NvSfjbxDM
         k6slpOhvOCYzWn5Bg3Wcdqa1/vFsrDPr/vy7mUZMHosAV5C8a+flOy3dw0Pgmgb1N/BJ
         cpKonNffgTvEwak1f4k9aGFbi/Ngb+qHe31Cns4LwNPySI7qkW9A2cdiaE6DB+ckHZiU
         JZVgNljmL92O9lmakhXPtwJMwSXxz/bv3nJHcMreRxRB/ORbpY14ewMe+QPzucSdgMU4
         hQtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797732401; x=1798337201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
        b=MZMSBTR6+vqCwF3ReQHfb92oN4yrQivaBaUx7O5GmD/zdJ96JgXUNGKS4GEsw96fYa
         //4Hxb6+KEYy/GvqYHVpzAkrLHoFS6LwVBnv+vLH9tuakWAXHHtXmBWkcb2NAWoDWe2a
         jgbFAoN3Ti8SFRrntM3EWIGwLiRM7I30Z5goeXUKEoGBu48K/tPWw0TQ130e0lOg7WNd
         qFI7El5ojoF1w/qdqVuU+FszTKFrUmcPkvanwW+SoJESFmD9HzVmpn1T171A+jtxo2/+
         1u7pofM9enMXTwrdjGzG3J1b5KH+gsDiw06CVGbyK+OcP9g+po7B6f/WuP7o4ULTtpaW
         Z7xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797732401; x=1798337201;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
        b=Mir74fcuPgxia2wZxcF+3kTpRpyKmjHkLqZJAJHiy4EBko9fTZEAvptV32UEZmLjMT
         YkU7caLQbqZq52VxcbSu/C0HZ18ycDo1QuIkMwDKpSjZQ63wfnVcuC2hAVvID6Gu0dCp
         ysml1a5hl7IvnW4whQDGbpfpoooHRRDUniIgJIR4exqOJPRh2BRtxtVl2jpb7qvr0WIc
         b0MDA4hxfvQdJ4EuVsngVkTqXEL66u2yp3xVTYrS/InuuVvIp7+5ZMR4VDg5CK7bxksx
         jZUSlWvOTp/Mptl4oeZlLtKD+T3h0HdEOj3sOpb0+n0iJAVxiN7PlnFPoB5YVYkQNPlb
         0aTA==
X-Forwarded-Encrypted: i=1; AL+hErGP1k+JY4Hc+zp2/CSz99wWGVbCk0s/0DTFBhMVxmIU5Aj2wDu5nmxlbE/MNjNF3piM9u5TgqSiyZtSOJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCCWxDU5PmzEscPlJ9s2RkpsRaJZO6/eGRXSbi5CaAxpilyON1
	D+pc4xdCaJk3Qq5Z3KUytRukbUKXSOMDCNr1fOlkT2JLarPNFfHsVaNWWJfsFdwNQB5byK9sfn7
	On+/cSQ4j1PcKZw2QH+jd3pjrcKlUz8Q=
X-Gm-Gg: AZFdTZdNm6ie9dbh1wMcyGhgcRjYy0dyImt1r0Ln/FhKkeKtoYmrP8UvO6iVgb7ubmF
	y/hDtd2DUndMVYg6uhNG86IZVtCGU+Gaayrn0al6tZGq0ch8rITx1hB8CQfi7LvUvX7jILvhsnG
	53fVMZPM7Z63j2N4Dab01t+lXcFNZ1MYhaLYOF1WAQ2CyoVBRx+uVc4yHQXJjoXRwBj2pCwXDtS
	xAbpQ1CikdiUQRmbGBfZ8r6ucOHiLX599vFimy9Xw4qEdg4OfD75YmYJsEuqkBRR+GIGDj/7bur
	qQ30KA+AFNUYGCiKiiPXyzYVefBSA6IJ/Gm/j5+6UNTUWQE04lDiP9JTyFbXZ0NT/re9Dj79ETy
	U8XseSFr4yFlZ4G62RQGlUmtKperP/TVWRg3hdRO5xGzA+58nVaNdfFN/19I=
X-Received: by 2002:a05:690c:fca:b0:8b4:ddd4:d554 with SMTP id
 00721157ae682-8b8e34252e6mr10010077b3.65.1797732401331; Sat, 19 Dec 2026
 18:06:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219083021.772558-1-l1za0.sec@gmail.com> <20261219210224.29d2b974@robin>
In-Reply-To: <20261219210224.29d2b974@robin>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 10:06:29 +0800
X-Gm-Features: Aa3M54qYTqk3d9WkLQ3qsMaIn4YqgAMH1kOfhL8xDI4HoLS7KM_9Ff82yOc4Q4I
Message-ID: <CAAwbnpfLES-5DEo7=EkyOt9QO0kLy2RY9GwCB__+beTPbRwBGg@mail.gmail.com>
Subject: Re: [PATCH] tracing: reject cross-instance named histograms with variables
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, sh_def@163.com, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 10:02=E2=80=AFAM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Sat, 19 Dec 2026 16:30:21 +0800
> l1za0.sec@gmail.com wrote:
>
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > Named histogram data with variables holds a reference to its trace
> > array. Sharing it across instances can make instance removal release
> > the final histogram under trace_types_lock and recursively acquire that
> > lock in trace_array_put(). Reject cross-instance reuse when the shared
> > histogram has variables or variable references.
>
> You can stop fixing named histogram bugs. I'm deprecating it. It's too
> complex and doesn't have any known users.
>
> -- Steve

Understood. Thanks for the clarification.

Best regards,
Haocheng, Yihe
