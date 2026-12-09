Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796802039;
	b=DKuCPd3QA7o/hYqGDpLfnf9GcgcFC1q9P85eGzMmwwvALEWyQqx/oz5YbgYreI8lvK0C
	 X6BJPmd0dj3lGrgDKQKCaLctFU+9569zOGV2+4lCt5GgK9m35JTNrPLn7MHs94tMhIQVH
	 ZJ/W+gtnuaQotR2u23Wik5DXFXy5N/3oyJTaZLc1ROGSI21hj+wazRRmNowbRtgZdXuTJ
	 pWoSdtepXo6aKulxVEw25m1AU/1OtED7/LSaYOSEgCLwS11fLG7u/b095Mlc8sM/54w1t
	 01AfEQYgII0JzJL3NtU+Fu3XkNfXVwzL/6gpehvLXFt6kcqF3MhmuQcF37saFfiAsKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6NpuwVX+0kd4dG2I6Ji7QnQOn3xgwSDTDN71CNnhgRM=;
	b=UbSEky5esO51NZxh1HiYAx/aSMWEPCTr8Ibx7VhhotU8ZaPn+5hWps0gq3tmAbX3plBI
	 oH6/laIbogUoey8o0y3pTKbwxXJN8iagl52JUZSa2lX+qOMqamMQ+ZjNhQWp7FEk+VaS9
	 oilIz5wmvHdLUesFv6crkeGTvBew7h9ujVnxDDy5grQ0dhCnPjyJUDdUjrSQxwl6U94FX
	 QNyIhnWq2II2o/xLsu/ZiG1xFc0iLzbCc5y+gh4jOrcHEvXmhzt7P+G099pxTNa2YzeeA
	 qdsDctlxq3EwU6MKKiQaOc7SgGsUQEGDE1vCyKOmMX+aLWLbVMm5QxxkSxijs/C6mng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=g94LW3CZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F04606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=g94LW3CZ
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso500173a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:40:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796802036; cv=none;
        d=google.com; s=arc-20260327;
        b=jGiHqGkJDd8X3769aHYE/7yKakzaycTtF266dIr3D0G9c0uEW9UJI8A21E4pGjieQu
         8wqKFi3k43qbZVAnxIAVpFIMXKNNerzsOqBAWsOw/zWHcFzlXOkiAj67VyxtOjrDTIpy
         FojOHLZBRYveFQa/iUC6KKL7xQzheDt/uuO2g+DPcESonC4mYv1maRtjJUVsZMFA9BMH
         AZ0PNYxKx1N2rKNYv9ABwZqAYGwUFMgPqa2HzRoq8xj2+22MYliQWxAYEbyhPc4KNQ4h
         KZYAiOZeqbdDeNHRmXDcMWHkeabLIFg36Bao3oc4cLT2heRbRP4xOWR2J2m/C8GRpylt
         pi9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6NpuwVX+0kd4dG2I6Ji7QnQOn3xgwSDTDN71CNnhgRM=;
        fh=mPVklT4UwJG4uhwI/V1zzECQX8qmQ/1MBJEFrxMUrEk=;
        b=SkH4btA6qcH4F+ymZTVs7/p8KcTUQYNHx4Ev9SfdPfNKJO3/N5haPjEt57cQhwgO8F
         ESCUG+9nWoOe2H3gwsY++pbQ1UymYY8XkfdItuwCSeQULRhqzLFZdOPnevHY4BJ84rxR
         OeCYtMd+LpcWNi4FWo4bOdg7dbzJ2ewV50xbnJp+Tsr8OBfXLVKs5kSTyxkX2GCzAQOK
         sTvpa/u4w8HVUxzuijUaEVO1cqXLGWfwOsyLrVz+Id72kch1zXdlxo7dTpoWV2O/la9O
         vXAACOQZkWahTDN/2KL0DEL07SV1mhwH4QDTFoYQN0jixJuXBhCB5+K9UfxdWd2Fy+pU
         TITQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796802036; x=1797406836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6NpuwVX+0kd4dG2I6Ji7QnQOn3xgwSDTDN71CNnhgRM=;
        b=g94LW3CZvmMOh/Us2YrFmELOT0sDSBhm/7J0D3FA2KbO8VOaP7V76PCYmdHMGSBEWW
         osg8bMgmTyHsxf62UWLYRUBnYAH5J6mRdi0osZhixxp0EGIGm3NbI8jfltouG08fOx1M
         2Qi+XZ3Mv1HK5VLlhY4cyYBv8rPfKHD8X25iU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802036; x=1797406836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6NpuwVX+0kd4dG2I6Ji7QnQOn3xgwSDTDN71CNnhgRM=;
        b=zxiWQVH9RxBqbtlu1GcaMG/nSCsEimq5uf2SRtdnlzvE0ivicPA7EBIApiYbwx8C3/
         bugWZTYW4968+vRXGED3NizhCbGW2ToZTmfVx7DzvGaor1G01TAZIncrjzp1ONLfN0jj
         uzXp8zeg/EJMaZdvPaO8YERIBc8q+CcGWhp35KGMZl5SHzm8ey9Rjde7mYiqbfvay7U8
         grZAcZtjA3aaENZLM5VHmnRq62ioqYhYrObDp/VSz/gl2/MfXki535Re4I34gR4j5TKr
         vSVaUkkDbVEdyxltiWypGPSIOOZs+xh+vJoaIe4Pa6b/YVRAhfL+vVGPS+iZJEYXfgDe
         W5gQ==
X-Forwarded-Encrypted: i=1; AL+hErGHwCh3kH1Nbck3bPaoRVgU+LcUL9A8zczumzdPXJElK02lWE+j961LxPofdrcOi7pFrXAOLZd4y3SZGxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnfKFcReQnAyKm5EqImNorO501laeSUAizdwG1mktMZirh5Qd6
	NVT20AwReJiif4CkZY+M9Q8p3hTWDhrMY0qbnmkpVo1VrUGRqZ9m/czgWYDFdvQNUm9H44reUa7
	6gpvpw0l20JsXjZRfPB53oW4a4Q4QAbksekXPqruVuw==
X-Gm-Gg: AZFdTZeF0Ps7BHxHGYWSOU7rzyRj/00kAEwE969mT5oCQdUtLydE64sWdz9UE5xYrBr
	FmC2GlFE+LutqPGrHdQeCA+0MjMlGN0rVUJT38iYwrakjwdyYv43aT8PlPlsFKBA8AtXGY/fhFz
	0zMY6KDiFGMoxfdVsht8o4bipyF89gIThE4kRdi2aKhBeMeQKaui6Ebapos8+HP7naq2O1Z9KyV
	WAry7+rvI6Lr1jLKgTNLCVAKDJdCDltqPTtUlejagJpjzLB2HVdRgv5o6tmGssSxFmK3Vex3wwG
	5ko9Qoc8fD4z7oenFnLS8Ox/yZaOGpkKNKZ0PuhAEtPNgzW6MKGfTH2gW/UCP+xeaTxRFK0DXbu
	Y3kwsQvA/dpli14typRAA2lh/OwDf/gE3gYelbnErk/isMzOBEgZBWfM8RR/2MZAr2fp1t9edys
	8qOqhiDAo+g1Fm33Ytbg9AIYvZWA3xaxXjhHd0cDizGIFtjwnw5O26S8yn
X-Received: by 2002:a05:6402:1cc2:b0:6bc:772e:d293 with SMTP id
 4fb4d7f45d1cf-6be65fc0b47mr1028000a12.28.1796802036263; Tue, 08 Dec 2026
 23:40:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208171242.443879-1-piyus@iiitd.ac.in> <3e6637ff-2fe5-426e-9278-88b30054e9e4@linuxfoundation.org>
In-Reply-To: <3e6637ff-2fe5-426e-9278-88b30054e9e4@linuxfoundation.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Wed, 9 Dec 2026 13:10:24 +0530
X-Gm-Features: Aa3M54oYlSz6WHmxjvY2QZD3NYakcGJ3UZtlEAyjYk4kWRQ-4d2YvCjhtMhzDWA
Message-ID: <CADq=QSzNfYCNxjpraAdJRi2-_0AAH-sy0MjJbPmChZC2+QsU+A@mail.gmail.com>
Subject: Re: [PATCH] usbip: reject a negative actual_length in RET_SUBMIT
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	Hongren Zheng <i@zenithal.me>, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shuah,

Thanks for the reviews! Our understanding is that actual_length
represents the length of a message coming from a potentially malicious
server whose USB device is attached to a victim client. The victim
machine checks that actual_length is not greater than
transfer_buffer_length to prevent memory corruption.

However, in usbip_recv_xbuff, if usb_pipeout(urb->pipe) returns true,
the size > urb->transfer_buffer_length check is skipped, the routine
returns 0, and urb->status remains zero. vhci_recv_ret_submit then
calls usb_hcd_giveback_urb, which in turn calls
__usb_hcd_giveback_urb. Inside __usb_hcd_giveback_urb, the following
check is skipped because actual_length is greater than
transfer_buffer_length:

if (unlikely((urb->transfer_flags & URB_SHORT_NOT_OK) &&
   urb->actual_length < urb->transfer_buffer_length &&
   !status))
       status =3D -EREMOTEIO;

We believe an unconditional check at the top of
__usb_hcd_giveback_urb() could also work:

if (unlikely(urb->actual_length > urb->transfer_buffer_length && !status)) =
{
    urb->actual_length =3D 0;
    status =3D -EOVERFLOW;
}

Our v2 patch adds a check before usb_pipeout so the status can be set
to -EPROTO in the caller. We structured v2 this way because the length
check already exists in the code, and we have verified that our
reproducer no longer works with this patch applied. Please let me know
if this sounds OK to you.

Best,
Piyus

On Wed, Dec 9, 2026 at 2:08=E2=80=AFAM Shuah Khan <skhan@linuxfoundation.or=
g> wrote:
>
> On 12/8/26 10:12, Piyus Kedia wrote:
> > usbip_pack_ret_submit() copies actual_length from the server's
> > RET_SUBMIT into the URB.  usbip_recv_xbuff() rejects a value larger
> > than transfer_buffer_length, but a negative one takes the "no need to
> > recv xbuff" return, so vhci_recv_ret_submit() gives the URB back with
> > status 0 and that length.  With a server that answers cdc-wdm's
> > GET_ENCAPSULATED_RESPONSE with actual_length -16:
> >
> >    BUG: KASAN: out-of-bounds in wdm_in_callback+0x302/0x560
> >    Read of size 18446744073709551600 at addr ffff88802709e800
> >     wdm_in_callback (drivers/usb/class/cdc-wdm.c:227)
> >     __usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1657)
> >     usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1741)
> >     vhci_recv_ret_submit (drivers/usb/usbip/vhci_rx.c:108)
> >     vhci_rx_loop (drivers/usb/usbip/vhci_rx.c:266)
> >
> > usbfs uses the length as well.  With usbfs_snoop set, snoop_urb_data()
> > dumps past the buffer.  usbfs splits a 16448-byte bulk URB on vhci_hcd
> > into a 16384- and a 64-byte buffer, and USBDEVFS_REAPURB then copies
> > 16384 bytes from the 64-byte one to user space.
> >
> > Reject a negative actual_length like a too large one: the URB then
> > completes with -EPROTO and no data, and the connection is shut down.
>
> Sure, but is this the right place to check the condition? Investigate
> further to find the right place for this check.
>
> Also, please describe the problem in your own words to tell me that
> you understood the problem and the fix you are proposing.
>
> thanks,
> -- Shuah
