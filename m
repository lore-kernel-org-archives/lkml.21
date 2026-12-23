Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798057667;
	b=xa1SOT4hE7m+Y2sGu++Ol22KAt68PGZddUXR5Vcd56u3IjVBdCMi7iz2QTWkWupEKDp+
	 RPnZ8L5Yzn9NckGdMgXaoBlzL0T+GU+cpoOCrNgjPrV7904n3Ve1LM85WyGw9I/e8Jw7r
	 mq3M3G9WH0dUOx0vxc3j0UmHW3ewlAn+MaKdKQGG3z4530oP3N58e/zPheUOWPirxwuLf
	 FfNqu9tVgk29YszxIegiBWq0RD0xSMEjvk34d2nGnH2L5Kqb0sHbutEdIAx9YRfhecCY9
	 8rJ88zj2v+2jzpzHX9RdewSTpExx5EaTMvbmGihNN1JscvFD8R/R2GyaVrCG4jPL3Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
	b=Pnq77zmc5+hoBHk7hk0+xWmrShxYLFutNnH1njjB2ct4JGVm2eO8YDGzJ0MjurErsBo6
	 tnNHuNjJi4dL4uV1oFjTo+39rxvKQfeyXXRmj3N5huxDoI5htsyR6zyDjuHLK3xlDCpva
	 KSVRl4IKLa6gWxZ8vLZ7RCOl7tOiPQbi1KUIsceOIlomSOczSpGOTBAF9eZCQ/PsXHkFR
	 NAC7vvEDw2KNVlxtgIyB/YPCD3I2juyslqE9xVpFXhLfj+bVB/mcgnmIOI9CZiVI0CFlc
	 jTF/HaYg3BlJ83QKi9Q/mvGlYerPIkZXu9RaSwXX3li3AS+TZ6jJQ8uqtX/8zHpPiWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2mYBgRj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174B2606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174B2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2mYBgRj
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1453364b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798057666; cv=none;
        d=google.com; s=arc-20260327;
        b=VYOsg6wEZOXyVH2fjNLENoFqVuVaxfW7pm66ndhNByEj5myWhITMmEA6dAtB8MlLl4
         NmnFKyJ4TqyU0dpTUN7aUgEBrw1KHZCl1+0mANRWJBJV9k+BQ1y2F9UbFCWudwb36LE8
         6n/qTbgk+zwg9IC/zM67MrMKFfDDAvlugE1Bnz0A6V++sLUq1j7vAsutvG75yv0xYrs4
         9sWzuwNcJQpuAIiTLTw2CJBKHnuOscZ04Mh+BDoyMgmL0wOQ30/ZJGGGT+0DTpHegpbX
         QBpLSlm+dIa8RnRBnlUV/Zy5U6ETiev+1wiXstaMYudZZOAV1gIr5N7hRViHfUqpL6w0
         lTsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        fh=wi1MKxlQpyqXr0FqiWkg+fHswoeTIPSg0X6hP5cwkDU=;
        b=PFnJHP2uSddtDz/5mfAJF2eINnnsplwDxlrUFxcnmzxz38MOU0z5WeWSCNEL7jmllv
         LHY/kz0UUzsKJveXg/i7HWFyfUzX6+Rjkf8xM3Gz1AnwyuqJyX2CDk+7V+afCwvugn3h
         zz5WC9vFBnUT5Q5FDlgGCIDtL2EQX3EOlpsje3f9sWxEcOFtHF7SRVugn80APKuAvY7d
         0MNU50Bp42m2GWa/BkCQq4UtGy/6+rgCAmnHjH07ioLokrdFgizMDwDJsjhmCVZ3AkEb
         bCYB/n0Wbp2IddEbjJC8ublcwKk5nfmOrHIGxWHlwUxpDSPf4RucJn7hCLOFSgvstA6M
         RdJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057666; x=1798662466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        b=p2mYBgRjuEwgBx4A8+WgmsX6HHTx5PlTPrJss8oh+wsYn27TztzRcB8o47QDioGO/j
         3Ahhxm6258EnwTHpyYtUs2HyOn9eTOHZsAPyeapYHudhmGxVgJZpA9d/R7aN8td7pZ5m
         RXF/LAyAh24JuNq/tYZFOuz/ZT5iAh5skPK78ETBixbqzzBryegA2i63iYjzLhTcbvFC
         lusb/F25FNo6+qlBugAG8OL2DWbBe87/FiJ+gQu3/CGSmUsu55Q64tUsjYN1Wh6tOlfK
         6z6pqoTmc/R1TagYdUD5p5ZHb9XHob9Ife5c/hxP12I5s3d09cVT3+PYkalfTtW8DLzh
         toxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057666; x=1798662466;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        b=wLkoxDpKhm8x/dSw612MjS48EqSdLOaoKWoEhTbHtxJETb/+l8o75zdt1CM39VlJ1C
         igVZZod03Lzb0Xz3T67SxK3qXGfz2kgFqPmAJoLWuNw/Q6q1dWDCFVnRk3RrPIU4N8PB
         Pfe4+KKWcrFGE4BEXXI+m/4Ye5PCOv6GBbFVpKVMmFteWSFCMkhM7NotmLpEmLn+0VX9
         93+9XYWST8fWDwfJFfwhi1NUjEpyvkGSjWy4Ogt1tKDem41TA0tdJfDA99Z34688EhQ4
         GjYNj0MC0zYxpYIh2eVPhDLwn8XrKPPec++UTwLaXAQWs/bc5FDOD2fCr0zxCnPTUHyw
         FpzA==
X-Forwarded-Encrypted: i=1; AL+hErH18/H65lUjlTf7KJBBP3PdXwg5H+eSFpT7xom+ZjKhbgCnAXtfC65Lmh2b98swNGJJ4wGBHpKhoAhqJpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD0ark7seKSlyL2p7fpbq5bzt7NAN7c2Cq0hWoHjYEgZ5Tj58C
	WnsGDv6oMhjKiI2t227HDhvkKLgsqTqY9I9uK35AJXIsxjXK1Lm3kntpnJPDQCOywOMx+ZaHpUn
	54y+sEOHLjJyqZSLR/lVU91ltLC1Wz8M=
X-Gm-Gg: AZFdTZc3mTCuFRHOxrfZmNNoxSEhVX7q0NwYsem9LRMh9CJSqNSEyBENQtY0SSXm4Yc
	aa2AnGjsFp1uiEmapjxwSQYy2b42tm5b+w7hb4Bur/riEkIxqBDd/bU280InGBD/ckJcgt5uKNs
	7KrVYs1OiTSm8fYlQwJWCnb88y4PRyHSaC6fSDFZxD0YUIxA1rUdE5du8EimeU0YDElv/3o4YjR
	DRaRRfERx5YTO38HWnuGjdLRhw2ETTKIFcqF19XYGwEdWQ+J54kJMIvADHGjFbWm8ebEUd5q9cF
	7tf0b/p20q+oTC3dNd1wz/XqklbyUSnE4nwRuLjVpMjQj59WxLK04+nxdBggbOM9Ooh8vbRdcqD
	2O3nKLSiMkcAi8JdYAs8s5u/0lWmo1DS5HJ3LKngeFZiAq9vb6qhDadIM2TxN6ew+HkxhZupRVn
	jbfNWGHBTocm3SpXcEOrxmRaok4AjgRWxiKC9GW25KGfcRcv0N9hwTQaoKmjxcodfLe1X+qBAei
	DHLDHY=
X-Received: by 2002:a05:6a00:2e98:b0:8f2:280c:6b6e with SMTP id
 d2e1a72fcca58-8f274e38675mr6130824b3a.57.1798057666377; Wed, 23 Dec 2026
 12:27:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219044738.3926117-1-l1za0.sec@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 23 Dec 2026 15:27:34 -0500
X-Gm-Features: Aa3M54p2Y0bI0Wkz3nn-bR7Byh9yf3LNQlskXsIf03mouN2Uot6UTNNslI97JQ8
Message-ID: <CADvbK_eg5StGe5ryu=42Wx62orfsjvdzySxK-30hpGHjCvFgtg@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: l1za0.sec@gmail.com
Cc: marcelo.leitner@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:47=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The out-of-the-blue chunk scan stops when exactly one chunk header
> remains. A final four-byte COOKIE ACK or SHUTDOWN ACK is consequently
> missed and the packet may receive the wrong response.
>
> Continue when a complete header remains, while still excluding a
> truncated header.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 0ead60804b64 ("sctp: properly validate chunk size in sctp_sf_ootb(=
)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  net/sctp/sm_statefuns.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index 6a4205d..c319a6e 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -3799,7 +3799,7 @@ enum sctp_disposition sctp_sf_ootb(struct net *net,
>                 }
>
>                 ch =3D (struct sctp_chunkhdr *)ch_end;
> -       } while (ch_end + sizeof(*ch) < skb_tail_pointer(skb));
> +       } while (ch_end + sizeof(*ch) <=3D skb_tail_pointer(skb));
>
>         if (ootb_shut_ack)
>                 return sctp_sf_shut_8_4_5(net, ep, asoc, type, arg, comma=
nds);
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Acked-by: Xin Long <lucien.xin@gmail.com>
