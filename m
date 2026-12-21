Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837661;
	b=jSsrdyNHKCPCwTUgBA5zVSQhRx6vAmOHXi1igdUNV6oVqMqeU2sZKNEn4gyFmCiWGhWf
	 Zneo4yrSUVmSjh7qr5B1uRtfIdAnKejCBensUhzH6SCQx1zeW+KaakVj4g4VfuH9CwqKs
	 nD+SZYDnnXOVTsgcw83qS51Zsjy9yHzzwRnHyo73vyb2BMyRG5XUbjYUVtVtOKa2RrMFp
	 IMIewCaHYNGvq6DimtfPNvMRxDzkKK0hTMjTkcwhpCjKXvr+wI06hJsJDZHcx52IhTncs
	 HNRKqkCfi3+ADyy1dsZoBYE5smsZuua0WVq50FCBY8zMD7xTRfH3ISRwi7571o8MSCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o1WVkgAecCCS7+yNOvHA8k8pEv935n/qXYFOk49oYaY=;
	b=ukz0unmMJ2BIy0Db8x4MhDHnsBvAJlIC8AL3DpaL8nUz2Sjbf3Cj65lyecUqQvmVwRZv
	 XX5pnU+BA0VDCQHK+9mYGZzkVSmCLo9yD5Owobz6Mb3Fdz0EKKXKBCe+eiF42dHSgg7BL
	 VsQ7D0zZVZtYIgfpZ2yarMZQG9Q00fIEbZdNOTjN6cuNhKX5/vZ6wejV06n4MNcU4gxiU
	 bZNHjGmUqOy5vZTP63/fev3UrB+EbJt8JuHaSqYm6ZQ/CY/j51SJ0CxlVttisChAxbQne
	 B9frQ1fzXbrKLgpJO//Fgy0nmtPjY0TzLt/Ve+fIbz3rruPToCELu10hNpphycuPiMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkzygUEN;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94A7606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94A7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkzygUEN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so34171275e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797837659; x=1798442459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o1WVkgAecCCS7+yNOvHA8k8pEv935n/qXYFOk49oYaY=;
        b=HkzygUENCnfN6o8fDBwhgBc+yShnvL9QQ8wXBI3StZRgOAMbht0B/85bD8vzqLPXbw
         pjrjVFVjewAOWT2qiCRJxuuqgOQ1qpGi/OnOFiiczNlaEj/Ufgfq6HPlr5RXW4MFBF5H
         jEfWV5aMWn49N0R7tEgxHAcb3z23166GMUgCmzXrQOqkBmb+rZYPYDG64zmlVRPVmjAd
         QpyhhjALgvPVCFaXOc/pjQAB2I/IgkVYikN/4UxwQuqtEq8roFWh4/yeRwtcqPWq7wa8
         L2AotFnUgOmdCtbT30n29AC9F2uTvTQ5FuZ0jvAVFVShPd21l8/X3S9xWCj8/rpVYtWu
         bFMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837659; x=1798442459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o1WVkgAecCCS7+yNOvHA8k8pEv935n/qXYFOk49oYaY=;
        b=ySVlQQC5CQQtj2CL8cC2sPQL0WtwLY000I5dzDLP6wTF8nQJejKANJzr4G0/F0Sfl7
         C/7ajpro409J9154ZWnNW7XvJdRsk1wr4i01gXPSlTj9Pt4TIeQu2m0pSrZ81P39E9+W
         YWA1zySPRItI7TkTK4KCIWNyAgpu88+xiDJ/h0STbU3frmPRzh1dFvI4ISph6D285P4P
         AEt2YKlF0a3D3DdQ/IC/luBSOsXwnjUQ/Ysa35AScxg9c/H3maTgPhMTkQ0x9A7cd+sx
         dEkxKTDv0tRhZ/63hUmf/O9IhTJ5XAOQEoZQDpm6Pny2lI5dslxMQmDt2rV1W5J921rR
         9g1g==
X-Forwarded-Encrypted: i=1; AL+hErF2WEf+3SmZk7I7f6//zXCo8G0XEgkrWIx1loNqZm4CW4e8zGrHG6g+Iz7zSmhi/8vFLshHXAbHmC/QkNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPgMGeYiz+oKVaIeXRN4RCSijTB6roGZA2fYnlJieTi+6zsYAk
	XH1pxuo+vS2/6PZ9L9de0qUGXmrCPtU4/0l9egdIQ6RGFZIhISHa9nEH
X-Gm-Gg: AZFdTZcl2dQya3LJqVzj8gWRJ9botjJOw+taK/9ahdNTRpLkCADcaCOmnWMFwX5lB8c
	oRQyjEx9OJB3yJZLJB8u1RZm1SyLiUSay/Rd4722oGKKCqmjUUHnHCwjPkKLasXhf7dTXuYzHEc
	u2jW9sxAEHabjxVyfBeJocFSD7ZmN/WkbBxhJuih3h6x2Kek8g6FvfZwv0q9Hi07n7oKzbAh2Fl
	yR3DuEVw8p2WjHNyKitopuoUsCMavwMV5tc+ntJe3uwJpexMGMrULnnwG7yh/XqdWtjG8dpDAND
	UKeT3bl78IsP7anMPl6tZ7yDktXUKrllSL8ETMlQ0lf/8UaI6ENT2iS5yjje+PJ3gcPyuRh77js
	Ipp099y2nIv+nYiOP9ZLds8S8MXXKbWSsICLl/xKLMh4c2JxDqfH5tyBf2Eyklf4sIt8svlEeXs
	DdpGh45XFkI1GlmOYPLTs1Tt1lv/qo68wl+ORnRfmwO+6zNegcUhAVtzqzuceeqxEKMHIeKtZuf
	KoeDU1ZGxhRfuiLhZyoknPH00ElqkQ+znttigasYx+fFiiKTaisSOZ6C6SnfGRKShGBFbzgjcoM
	OjCER7Dyz/0S6j3/xILTInaYiZxc52lzLFrYKpLxU8o5GgInIqDvSHs=
X-Received: by 2002:a05:600c:a085:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bdb256837fmr101736665e9.22.1797837658961;
        Sun, 20 Dec 2026 23:20:58 -0800 (PST)
Received: from pumpkin ([213.122.47.161])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm9122235e9.3.2026.12.20.23.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:20:58 -0800 (PST)
Date: Mon, 21 Dec 2026 07:20:56 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 mmyangfl@gmail.com, horms@kernel.org, linux@armlinux.org.uk,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com,
 mail@tioan.org
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
Message-ID: <20261221072056.67f5ae08@pumpkin>
In-Reply-To: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
	<20261215064004.2133749-7-kyle.switch@motor-comm.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 14:40:04 +0800
Kyle Switch <kyle.switch@motor-comm.com> wrote:

> Add support for the Motorcomm YT922x family of Ethernet switches,
> which includes the YT9224 and YT9228. This patch only adds support
> for the YT9224; YT9228 is not supported yet.
> 
> This adds basic support for a working DSA switch, including
> .port_setup, .setup, .phylink_get_caps and .get_tag_protocol.
> Alongside the YT9224-specific additions, this touches shared yt921x
> code, so the blast radius on the existing YT921x path is called out
> below.
> 
> New functionality:
> - Add four dsa_switch_ops for the YT9224.
> - Implement a full phylink_mac_ops set (mac_config, mac_link_up,
>   mac_link_down, mac_select_pcs).
> - Add a new PCS driver in pcs-922x.c supporting SGMII, 1000BASE-X,
>   2500BASE-X and USXGMII.
> - Add two MDIO helpers, yt921x_intif_ext_read() and
>   yt921x_intif_ext_write().
> 
> Shared code changes (also used by the YT921x path):
> - Add YT921X_SPEED_5000 to the yt921x_speed enum and a SPEED_5000
>   case in ethtool_speed_to_yt921x().
> - Add an early return for YT9224 in yt921x_chip_detect(), skipping
>   the CHIP_MODE, EXTMODE.
...
> @@ -2254,6 +2260,11 @@ static void yt921x_dsa_teardown(struct dsa_switch *ds)
>  		yt921x_mbus_int_cleanup(priv);
>  }
>  
> +static bool yt921x_needs_extmode_check(u32 major)
> +{
> +	return (major == YT9224_MAJOR) ? false : true;

That shows a massive understanding of C

David
