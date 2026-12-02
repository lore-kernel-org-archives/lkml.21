Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796178288;
	b=tmkHyok9ppeupwDWOQrQUdWhHKSPCqmVKbDxOu4u/HsO1pYVpupen8xF8Hdr7yVBJoFu
	 FhYrv9TX93flkGjSIbbPUQJr+QMrYlY9iO1dYw+MR1lk9q3o5ECL5Sq6bHkh5WCwRnYWL
	 lRz7f/zLcDhZmV02F7bELQwx+PPlEkB64JiVQ5uGk8v3roFDX4hyq2U5M1wGODx675Kua
	 qB/nE1mhhJXdamVgxcqcJoetGNHqSLNdVocc1XZF/2KsdA9mTjdjwf4DaPsTLsg2kTpG9
	 J27Mpcj1H5GQI+lXwkbhhw9qKs1/sfaggDfGviQ1GU1npvYDGP3WsQbkK2zF5nJIc3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/h2r7Q2AHmiNM8Xxr+YK/zlx9yKgWJdVZ0P4BEIrxK8=;
	b=uQ0oYM30ZTbQp+C+mYQQ+QTdSDrN9p4YOmabr5WNT5McaKnLIhr+xyUrdvnbu3AZUbM7
	 ZI/cjYvxhAnDVLd7sPUVuyVuyWHaEEXCv8E4TRTqzK6x8HA5dldMVDvkKtTyb93PSRIbD
	 avBI9KUM5s0+3mKDstqG5vQags/1jAXSyLAHwHJk4TZL1ZxHDHq3w7qaUaBebcvnxKHv6
	 2K9c7e7BdqYCGaTVWGIhkxlN5styFwJnPrXuFybAo/dnCd2795O7qGoqKE9PbPE4WzLPD
	 EpIlTIyUaWJ54AguhPeARqbyaD36GHqpC06b0skTtdsGXNeOXkvvQ4tpc65M56N4DXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=FVeUw+uL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364E3606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 364E3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=FVeUw+uL
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa5103so7438037f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:24:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796178286; cv=none;
        d=google.com; s=arc-20260327;
        b=nscVFSS1otdRWwvz+AsXaTC1/tJsXSdfqf16fVizqHBRAkVQJmLsuXMIeBEW1NSxnM
         rhEpjhwircbNyj5q643+481BLggoYMJkDCBrlOIhOUyuREsLb2UX4eUfAr9Np4u1expQ
         8EBq/7t75zxqH8bInLN0kCLLFC/k0h4Ol0Dl3q0ygRfhAoIZpBT5RtnSbSaP534Ee8WQ
         +6gGPTFKhF9cQrAw7820quwOfLIT0fEWtQASWNbzXkVgZOHup/VHigk/w1UqcvFbX392
         TB032yk9FfRGCyDBDg4leTc6/GL0sTjr2l+/PfZ8mhMqlZgfDGlhmhjfOn4vg0XZzBqI
         gHdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/h2r7Q2AHmiNM8Xxr+YK/zlx9yKgWJdVZ0P4BEIrxK8=;
        fh=+l7wo98K6tI78A1cqH2+vUWUnT9tgOcFsJjzfoOgDr8=;
        b=jX0FtGpxwKRKhpK58G0yFVIk95emshaEvENaqkYJ7r8lGZoMlBmY/HySFqflivf75A
         0aDysuYAp6NR06iCLAw4xW2vXuSJPF1oawPlyYYtj2XttLlEGVVQYxq5Yk4c3zt0ecFw
         gD/uAbOmMk/RNMT9yPIQTZa0bOLjdE9X57aFxcVisCjL+u9uVuSI2pexVhKgBbGnQQHy
         5L+jMHjbE8Pg5yERfSgIJARRM4HShOa1XwAovhrGqC6x7dS1cmfrwsLgasmuO8q3JnN8
         +yrag7wvDPbKb0PhBQXd9gCVpBLy0VInKntrhPwhgEjYQTsaPv/bxbG4S7I6zjU1A/hk
         MUoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796178286; x=1796783086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/h2r7Q2AHmiNM8Xxr+YK/zlx9yKgWJdVZ0P4BEIrxK8=;
        b=FVeUw+uLI5GiVuLSve/OTkWb39SVqoBQuJAWYzoCoo+pDSzntKVJ4WiQzug+VrGiN1
         1SvN1IRNcTTUiE227cwyQjxrosw4TkoZ8QxUxEisECSSdt2sdoHzkWUjofej8SkvJV8g
         XXnQ394EVUSqY8fFQZtPrfoy1f3J3vbFJqiC2clIeh6lj+wa6fASdiuHAW+S3rUIEUtK
         myTCdihhX21BBgNtMIR+DIOx7X1I4uNpindehOsDClDDYdsEQ0JoC32IYfyibS18/nOI
         8pG072W/Ni+mdXgcerDIPG3q3tqcTr76sCHZqpuTnvFtx2+ZjkTs2H7qFTvwxtB58wMH
         au6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178286; x=1796783086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/h2r7Q2AHmiNM8Xxr+YK/zlx9yKgWJdVZ0P4BEIrxK8=;
        b=f+0iIOQ384iovIIYHNjQWlWPbLMulpFuIbx/LFtzVaJEilSIdpDwveMTKcYksqj2eI
         KWsyHg3XDpxQ+e8677FATdCgGhQkk7O4JmMl0fZaNo0bWbuwk9qTw4l7bbCXXPFVex8G
         CWvg+QmtgYyNs7fQXF5h6GPgIwsvuE39flvJP+UYFvjTOQidHteK8+rYQnDJnMP/hA1W
         jPqYbkfC/Q29CXdo2YvOHDfwxYNkYTdmYrdIJHzqjgrBd5zaYgPWO6DZs3UeAUbzciY4
         Be/LAaK5U8QITxdcOVCh8vYsgwCxoOgwaadM6ui+E9cVIQMdY66GbsTC0kVtEJ8a95vY
         0Ptg==
X-Forwarded-Encrypted: i=1; AL+hErHJfvasa6xX9JLa6rt1g6AviQoxPxQNZ+hdQfuZpQDzZze78jeQulH28kFS/b19y80+rilfc255Ozq1I8c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AAWPgpUmrxL6cWoTS8rhVDUTAE2lqAo32qxyxdpgRx/8aREw2
	WuvprnV2P4I82Wjl5T+2sBHB4MOnEq43pPxN7fWr7sgt47VceyuPh1g0HCoqsywDC453eLino2L
	sb18UyaP6K6Aq32x39AlupnHXaV5gT2GcU33eIAOuhA==
X-Gm-Gg: AZFdTZdYvKvhC1tSXWkx0fFsMdNQkf6PlWlPdmXQA5TGYqQ78Aql2KJGB3ITWFVP5SE
	n2bg7I6mJCBh/Iho8yN3gtygg5rh5DkIvM5ZFmcOT+PTE7dkQSt6ENa7n+96CYwDlVIA/h7qTdl
	kJPVBccVX8WMYCh6EhfTsUzA7htllNmUSduDVJr8lTjR/VQGK9l+J1/jt1LRZtGtLAhSof2xftF
	mpuFId6WFOiOyVIovBnGrezRELpltmwpLMxlXFlkd8/E9KgNp9mYUqauuau1GS1Mq/Nb2Fwf9t+
	EEhX45qBjvVd6ADzuJ0L8mr+khgC3iqJXFIarKm8LVgGg0ufoc+04dxHZBmG7Uq/dtd8xUPL7Hu
	D40ws2KZzpeBuUZyFlYFPZD694+ryKjYZODZMooPDQaPknnC1svb6O8GdGPKWhMh5vI39QsQ0j6
	Bv451TljHBVE8onDVTkBpXDagIzg==
X-Received: by 2002:adf:e197:0:b0:48e:7a41:d78e with SMTP id
 ffacd0b85a97d-4abb36787bamr67430319f8f.19.1796178286167; Tue, 01 Dec 2026
 18:24:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
 <20261201224521.11feb037.michal.pecio@gmail.com>
In-Reply-To: <20261201224521.11feb037.michal.pecio@gmail.com>
From: Artem Dinaburg <artem@trailofbits.com>
Date: Tue, 1 Dec 2026 21:24:10 -0500
X-Gm-Features: Aa3M54rdPE6Z20K5SvdttNOYlaSbosxHnEAB04XJ3nt7IlB_c43R8cy3OcTbfaE
Message-ID: <CAP3zxaDTVvO=81f_Gjwc6N8HeQi3Z96nB5RrJzfQC1-TyBDBKw@mail.gmail.com>
Subject: Re: [PATCH] usb: xhci: reject bulk transfers beyond mapped scatterlists
To: Michal Pecio <michal.pecio@gmail.com>
Cc: mathias.nyman@intel.com, stern@rowland.harvard.edu, 
	gregkh@linuxfoundation.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Michal wrote:
> Which one and how exactly?
>
> That's a driver bug, albeit one which could conceivably
> be triggered by a nonconforming device.

Hi Michal,

The driver is shuttle_usbat. For device-to-host commands other than
READ_10 and READ_CD, usbat_hp8200e_transport() reads the response
length from the device's LBA_ME/LBA_HI registers and passes it to
usbat_read_block() without comparing it to scsi_bufflen(srb). A device
that reports 255 bytes for a 36-byte INQUIRY gets usb_sg_init() called
with a length larger than the scatterlist. We are working on a fix for
that driver.

The URB is still invalid, though, and usb_submit_urb() already rejects
other invalid SG URBs (the maxpacket check in that same branch). An URB
whose length exceeds its scatterlist should be rejected there too. Both
the driver and usb_submit_urb() need fixing, so I was going to send the
core check as v2.

Thanks,
Artem Dinaburg

On Tue, Dec 1, 2026 at 4:45=E2=80=AFPM Michal Pecio <michal.pecio@gmail.com=
> wrote:
>
> On Tue,  1 Dec 2026 15:24:40 -0500, Artem Dinaburg wrote:
> > A bulk or interrupt URB can request more bytes than its mapped
> > scatterlist covers. count_sg_trbs_needed() counts only the mapped
> > entries, but xhci_queue_bulk_tx() queues TRBs until the requested lengt=
h
> > is reached. After the final entry it continues from the last DMA addres=
s
> > and length, so the controller transfers data outside the mapping.
> >
> > A USB device can cause this mismatch.
>
> Which one and how exactly?
>
> That's a driver bug, albeit one which could conceivably
> be triggered by a nonconforming device.
>
> Regards,
> Michal
