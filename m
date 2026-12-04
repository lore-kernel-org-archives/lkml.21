Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396247;
	b=OA8H9bU94JvetJzQnEbZI3dp8gzLZqBbm7p1oq9EOQmn0TJWs6lgN9FA1ndMYIHcJJ40
	 Tr3lWY2lYjoyJ0xQ8MDBedU+MVNdK+rdbBKTU6bL69k+Rxxgl1XBfxqBw7vhQngDrxT5n
	 Qt0XxJoxb0WOFRmbgJYFqTosST8bZtc6LBosIn7EH5sQVe1+NKdnnElI4MD3JW8xJOQIS
	 pbOrG3snChPxZqMuS+KFmEBN3dZrnOMDbhJjyJfUmpJ+A0nPbt0p70fIm9oFFShpf69jb
	 qlNxD97MZmAHTqJd463bHtuQEmBZU9RyMxDFoRv0BPU5cwiURNiZ4qNtmG7GE7h+M5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GG3y3UZ4glegjbFFmhHVJ4+KkPCb8TRFWXbTwnGkRDg=;
	b=VZjRcSwFOzZ16L4ZwP0uJPkVicDpssG/K/JHwZ4/U75MUPsjqV4XppMXranCp5vxJYGc
	 8PJWbGfl0uZMEODh9qaxGhAhEiDwyKfktj7+NnUBNcjryV7yyEbvY6fQh+Uh/WAkWO0U6
	 ra34bZuJZNOdw7ZhB3eC1Zh8Yfkl47hZzFscXkjgYIh3yUMfKB1P20QT4tpyUONMZYkkN
	 CHRNKRAwGWnmIEVh5mrLXZdxogxYJsW68aQDsmg3xirSYvqbJ28YPwtBlaAYgovVfYhhj
	 KVtq1HDAJl2rAxHEjC+N3t8ZHCM2ENp2VFYbsZl/6t4/xlJRJ0LVZCksA/hULJJbNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Hly0+ZD3;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C901606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C901606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Hly0+ZD3
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921df18a675so7980256d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796396246; x=1797001046; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GG3y3UZ4glegjbFFmhHVJ4+KkPCb8TRFWXbTwnGkRDg=;
        b=Hly0+ZD3LLuvV27z4N+KER6vqdPelVqNBD34lIH2M1BweNOE0ZmtcIK9nxPwwrBaxq
         AHpn5iIaiL8DxWAQ+OfTdcCVPG5nO9y89qjYePKX4BDhKmVKMReez44l2ktxro8dtCd4
         5UeXSoNa0ia7v0HHdBEjb0X835YOTKFdowe/8TX/OKwuuu6DrETqG0vh/DXSlZrnJDoa
         Da6rgqKOHq58YkHfwtnNxjMqtywhVhWNHW5OAEiHOcAgJBbEjTVE+nFDWNIaDuLL0HLD
         aXbgiz1ldNLxuUPNsGPD5mcK04e+JePsJrXf4v3RZ9BBXBoNXBlq3qSRfCs3QEc2bVdN
         Qv2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396246; x=1797001046;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GG3y3UZ4glegjbFFmhHVJ4+KkPCb8TRFWXbTwnGkRDg=;
        b=GfmLnqeG6dE2cLrbIRgAAG9C2Gc927YYu5iJXGPTW/pjPxCci0pAViQor5smGfvZqc
         MSn+NSsBD3KmUPB1BW0OBNq3X1pAr7llZ5i0iIVKSpCSMXW59djCuu2BlgYrfh9Jkec0
         LdCSM05AOT+rR9wDJSVB9HMzIjpY4BjIzInFb3m+Vm4igvJbQ4NRAOhIB/tJGvqmPgFL
         xWnApJF58UnJo54M+6UxdvfXGQJUHfBZlkmhGQzV628xYccjjQb7WCRtAVUj7ovMz794
         RjxlKEKAlCXfiK4wlT4XcOm1lfyO5px9uLzWuliw+PpZFjyUrOPkO802GllapWrHlukl
         BCpw==
X-Forwarded-Encrypted: i=1; AL+hErHtjH8JbzRDr0N0c7vppc/Wr6PwdcBB4bjyGsU638WnPG0VhuFbEyr1rIlwh88AhO4b4/Vn9tfZXcnpfn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDoxnaPlOMyzqC4/ssv0Qv2KtSoiYl+a6+IZth1ybeXLFmlRyS
	pm5sHzh8BbU4I9Je1uM2zZErik3Y9S2miA9pIf33yyyov/XDxDJi5itKpn99exmQJar2mawg+HP
	1fecTLA==
X-Gm-Gg: AZFdTZff7UchukmUUs23RB82Bt/nY8B0t7dISTW+6VDY2p8X/H4jOIy8VODGyvjsmGG
	i7ubzdvjuWQUuamLWJ9FUbzd79W33G2I41KuiRAqAnWKmxCiF2inDSAZabJkpdrmzdftlzfApNn
	LQ7PMnUGFFQe4mb2TavtaVYDygVEqYGjICjtv5IdnGR5uNJ/KYyHZ2DCVpchoBF9lP81Q6v3cPD
	BlEYcFrQdCpUSXLwDqcJHkFe2yw25mAG0rSoSe7AcRqH0rFBGUk1yme3XODWuzqQNWbElCB1xsx
	/LGyQPQ0C67WYoF273Rgyw9Nj+0ascW071oWBahY2Jp0f+wI9zVJyWpFxIZrY9hg9O0NFcglx+R
	DnGTnlIiJryDdY/talI8FdPBVUsGffbXtRZmN1kvEfPoq+7l4ENhf48hRAB+9k0bnt8knkn+8BZ
	mPiulXpNDfGeiMhQsOA8EEW+sZ3PooUm1DA3kmTFxPywuGhBRgpqJ/gqnmSyvlUDW7ld7k4yiSO
	pvEreTl33nomwmTbHyQXHms4uDNBPSD6V38Vq0niz9SrrySd0EQcoR2F2qoRWzUQWpBb7hPf0xa
	7ecV8JYEmY05iXj8Ia3R3j/aMzWQ
X-Received: by 2002:a05:6214:5989:b0:921:d2af:b99e with SMTP id 6a1803df08f44-921e2471180mr31550316d6.34.1796396245933;
        Fri, 04 Dec 2026 06:57:25 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e3354sm25199306d6.2.2026.12.04.06.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:57:25 -0800 (PST)
Date: Fri, 4 Dec 2026 09:57:22 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: uhci: fix CONFIG_HAS_IOPORT guard in uhci-hcd.h
Message-ID: <a9d840f1-cf3d-472b-8466-f2b1bc84ea4f@rowland.harvard.edu>
References: <179634977291.74470.11965497793381468974@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179634977291.74470.11965497793381468974@163.com>

On Fri, Dec 04, 2026 at 10:02:53AM +0800, Pengpeng Hou wrote:
> In a UHCI build supporting both PCI and non-PCI host controllers, the
> register-access helper tests HAS_IOPORT instead of CONFIG_HAS_IOPORT.
> This prevents selection of the port-I/O path even for a PCI controller
> with an I/O base.
> 
> Use the actual configuration symbol, as the companion code already does.
> Keep MMIO for the non-PCI case.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: dc54ce3e603b ("usb: uhci: handle HAS_IOPORT dependencies")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Alan Stern <stern@rowland.harvard.edu>

We rely so heavily on the compiler to warn about misspelled names, we 
forget that the preprocessor doesn't always do it.  Thanks for fixing 
this.

Alan Stern

> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built uhci-hcd.o for ARM with Clang 18 and W=1 using the same mixed PCI
> and non-PCI configuration before and after the change. The preprocessed
> UHCI code gained the runtime PCI I/O-address check. No controller was
> exercised.
> 
>  drivers/usb/host/uhci-hcd.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/host/uhci-hcd.h b/drivers/usb/host/uhci-hcd.h
> index 4326d1f3ca768d02cf241f5c1275a840f504b711..f66bd22638dac06cacc684f5d2f7bcbf0fa5deb3 100644
> --- a/drivers/usb/host/uhci-hcd.h
> +++ b/drivers/usb/host/uhci-hcd.h
> @@ -548,7 +548,7 @@ static inline void uhci_writeb(const struct uhci_hcd *uhci, u8 val, int reg)
>  
>  #else
>  /* Support non-PCI host controllers */
> -#if defined(CONFIG_USB_PCI) && defined(HAS_IOPORT)
> +#if defined(CONFIG_USB_PCI) && defined(CONFIG_HAS_IOPORT)
>  /* Support PCI and non-PCI host controllers */
>  #define uhci_has_pci_registers(u)	((u)->io_addr != 0)
>  #else
> 
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> 
