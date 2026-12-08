Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762307;
	b=MGK2pWOLmEs9B5/x21QzqodGFZha3xgFl3LECbGjXOgI+YMRTs+RDXPN2xmHNjKkp5Vi
	 5AMeKk9edaDesVL9PR7V4pjHrGPYpnla2TL/HS56DAjz2Ha/QB7OrwB+lhRadhK75DVmp
	 ZwweOTtkZ+COUTVuRlZjxqkjKokAvnqFwACLgYJKV/wkYAoRLgtdZwaKymIRM8sXndhvG
	 /pxwOv9V8sw5m2IEdj5opMfvmv6j5upM1CsNLlYA5s9csFJl2gNSTiZr34HUWcP0z22SK
	 yp+ERzWhPnDZKV+NDZYo++4D8gkz+XBs8m08nu+r+ZoLX0sXhcQQ3nhKqrMeUHOdrAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0DK7W4CGyegmnkjicEGz/i+OpkcZ/fRHpmzjV7Kwld8=;
	b=s/cvbLtZfc7dOw+e/R0bYettONpObl7TROsV+8RQMwI9IRfCvc6i/H2A81zPecERDwMq
	 nhDaMLNkGXgi7PM5rCPq9AmKlko9OR7A7p44X2WsfvAwt48g6g1yXznyAKaQTGecNA7uK
	 3vaPtyFbGueOqH8H8Ta4P0Az4zmKk+tyo3ZlJqKjGJKvPOEXnOytMLQTxqIxn36VQZIXx
	 r+67YKzXpqL7xaPWUkkZH8UkbUK0zdyFv/TZuVdN4fMOe/pfDgqbqjE0YXYSAzKCcmbkA
	 V3Q11fFuUAE6JqLrhd2bZnLu0Pc76ljoJltMJ/DFD9PDYO9fztULwcGVOgaGXb6KOZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=GKXxxelN;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCCA606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCCA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=GKXxxelN
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-6d290b10a35so38597eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796762305; x=1797367105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0DK7W4CGyegmnkjicEGz/i+OpkcZ/fRHpmzjV7Kwld8=;
        b=GKXxxelN9Dx/d+C9E83VEBJG4lJ1Pt+AtiG/PdYNePWGJyM0LzklpSCVx0zjrUyNAB
         soP/2NHQU2s5dVqDmvDbD53dDXwAIZF5YromrNAuCzT19Zs5TZMOC4S3AO9Q9SKDwnR0
         mkBa9WR12XpE369iRk9ZM/h2YuMx2dl8rR6ew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796762305; x=1797367105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DK7W4CGyegmnkjicEGz/i+OpkcZ/fRHpmzjV7Kwld8=;
        b=Vf16S93oec0hGRfdeh8gHCt4r1vGykfCSI3tBJoNoJruUw5Bm3K01xjtWarF8eBqFD
         8XPXOcrzpAr8k+phlJGtgE08SE0cYLhV7vTvcYAbph1d1fE6J20MqTP697CcHfFtHvKj
         S8/0rRW8hs8FOoCV8W5BIdjD5FJzez0Hk/OTZ+4f9tXz7ts7Ny6Ak4lOMxMeC0NjqjdR
         gBH/dwBTNZOWLFACIM54WTeWzdB+K/vRozTb96A1GaTSTPDB4O5PhDkV8ivaee150xTl
         79aIUupnSW4Kg7Z+i9ZDzoXt966SAoD/Su99jb2zeeAatoPgraYizecuSDUwwDbZE8SH
         bLdA==
X-Forwarded-Encrypted: i=1; AL+hErHol3r6XiSaVQwSBFVSA6uCVQ32x98T9XuZKbKRKUzvQ9SxrdjUUD3jFiYKUYEH6REwuy74KTHLbiKfJj8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cN0FS252TNc1eiQW+5+cS5CXJWd8/mjtrPQH1XkStPKaIMtj5
	ifxDixjrAyB6l9FhIvGg8oosHVpWj/sv957kai/btoBIvbqTeYTOyltEqnGNmB38t3+XfGQHXmR
	q/haI3Y4=
X-Gm-Gg: AZFdTZdjA0xFk2DYY7WVOCcPgnHtYL+urzT6NvxqB/fnFxI2Ohxz99I3b8c7BKY3jsa
	PEKB5ke696snSS7jR8imWK4llxP4MO+FJJQWaa43UmlX956qAZoNYhucB4mvgUizLKlD8jPWK2o
	iYloY379Ynad2OEY86Jzu1+Se0NLU4/fL8UOCtUdwpYIFXTJMw5b8J5WKY+xIkwU6plRGvZFTmj
	T/+iP3DcjJJ73OrFMShyezjzj+rEYXrcp7gjNs0spS/SthMARfADXdj+uHQV/hmAYKfdULwCJbH
	hI/oOaI23lq43uAATWA1DjVRoF4Lc6VLufAsq0HpfgcHubxxfoxnCeBOAXY05QVFxHKQEXQPRWE
	j9sXvtbUvFmAbtbsHxksGvQ9SAfmJrsnoOHXFrn5hciemoH1S5a/y97nbdd6wRvdXmQF19BAckQ
	CaCInsdlZ6Z0LsgxttN1ekvsJu9BXRupHIFpNPMMeSnGJ41uFBHM7M5fwtXa7GIa9X/4sZNHPLm
	2Aq2wynFLA9zX8/YksNl8mve83tISdSP3wbHv68UDpcbLTLNvdWyWAGY+7ZnttqiKqDHAfmhAlt
	IMfxOBKfN6zQpt1oFNnE5BzZ7jxaz6l4+Fhc
X-Received: by 2002:a05:6820:161e:b0:71b:3f6d:610e with SMTP id 006d021491bc7-71c299e2b93mr631452eaf.33.1796762304963;
        Tue, 08 Dec 2026 12:38:24 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm482800fac.12.2026.12.08.12.38.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 12:38:23 -0800 (PST)
Message-ID: <3e6637ff-2fe5-426e-9278-88b30054e9e4@linuxfoundation.org>
Date: Tue, 8 Dec 2026 13:38:15 -0700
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
Subject: Re: [PATCH] usbip: reject a negative actual_length in RET_SUBMIT
To: Piyus Kedia <piyus@iiitd.ac.in>,
 Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan
 <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-usb@vger.kernel.org
Cc: Hongren Zheng <i@zenithal.me>, linux-kernel@vger.kernel.org,
 Kapil Vaswani <kapil@presceralabs.ai>, Shuah Khan <skhan@linuxfoundation.org>
References: <20261208171242.443879-1-piyus@iiitd.ac.in>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261208171242.443879-1-piyus@iiitd.ac.in>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 10:12, Piyus Kedia wrote:
> usbip_pack_ret_submit() copies actual_length from the server's
> RET_SUBMIT into the URB.  usbip_recv_xbuff() rejects a value larger
> than transfer_buffer_length, but a negative one takes the "no need to
> recv xbuff" return, so vhci_recv_ret_submit() gives the URB back with
> status 0 and that length.  With a server that answers cdc-wdm's
> GET_ENCAPSULATED_RESPONSE with actual_length -16:
> 
>    BUG: KASAN: out-of-bounds in wdm_in_callback+0x302/0x560
>    Read of size 18446744073709551600 at addr ffff88802709e800
>     wdm_in_callback (drivers/usb/class/cdc-wdm.c:227)
>     __usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1657)
>     usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1741)
>     vhci_recv_ret_submit (drivers/usb/usbip/vhci_rx.c:108)
>     vhci_rx_loop (drivers/usb/usbip/vhci_rx.c:266)
> 
> usbfs uses the length as well.  With usbfs_snoop set, snoop_urb_data()
> dumps past the buffer.  usbfs splits a 16448-byte bulk URB on vhci_hcd
> into a 16384- and a 64-byte buffer, and USBDEVFS_REAPURB then copies
> 16384 bytes from the 64-byte one to user space.
> 
> Reject a negative actual_length like a too large one: the URB then
> completes with -EPROTO and no data, and the connection is shut down.

Sure, but is this the right place to check the condition? Investigate
further to find the right place for this check.

Also, please describe the problem in your own words to tell me that
you understood the problem and the fix you are proposing.

thanks,
-- Shuah
