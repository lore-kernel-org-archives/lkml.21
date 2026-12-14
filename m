Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265268;
	b=u4pPbGF9OJtp3X0LKh6FfMNYGqBrHMCKSqsjNNE24sM6fPL1fvf4/btbiCy1MVcF+QNZ
	 yI4XOa6ywAY1XeSjlYVzhZksTEPePBZPZxNyxHrFXZaujNExHQT+t7Do+v9AdZCCmDU/i
	 1znheJJxaargw/7EB/rO2SD0/EO2LS1DGg4XUi/TOiXPdz+AVoIn+0LlxyHp2mKV995iL
	 51IeOV7LvTe+3nDRu9FJfJOnpKDzSxB7RN5Y4HUYylMUren3yMKFP0BxOHLXHXCQurLb9
	 OKzh7iBpMb+xgtiFZs/JGzzk4dffxhzS5fat/bAh8bGmj4cAuN2o2rJ7tLYEkpfcfgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5mGCyNiRHuoilkExOhTtzeXlE//ZwGz9YMojcr/gAOU=;
	b=wGgod6Me9hKLwR+FRgIq+JtjCJvhnWKYSbNzYjhhuGVkqGdw8wnDUS4EGJ5d/CGamayG
	 HzxGiX5WfWG8fZ45IeuBvHlHzYOqruVLPjDSaM4jAWc2OFemPHrp3Z8DCrQnhWQzIf6oN
	 elIjWi3StVQctp43gjwTggZY10bF5wv/lVZJUnSTSXIovieBCnk49ftXazaO6s129Fk94
	 ajJMzBgazrBQg83Um/mCISA/mbIaT2pdHm83RF6oXx8db9Id7qdg/Z/t1QjCx9JPiuiE2
	 o9H/EGpjzni3O02oAy8kTOrUMLoe7+nnTZMjRDeNUe/YSVMP0oUN6PdqiNB9ngUQLJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8qMwUT7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4342D606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4342D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8qMwUT7
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921df8ee95bso37293786d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:21:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265267; cv=none;
        d=google.com; s=arc-20260327;
        b=XUiir+k8pyDXo7KutcGRAR92zPjF6rEzkc4cZwAJPsMEduxsTzSkeMjq1Qwcabgxwv
         w6q3Vc1Fb/fJGB3IyUXr2tXs7dWoNPuo1Q0yKo159zDw7LU5/Kadsf0VD6JLNOWtl6rf
         cIYKAlGHT3w5ur/5NL9eVZV6f8F9oV9BGVAKaziCtZB9TkEFO72V8eNO6r9uyQrDJ04L
         m48wInf3hst+mKWBCXiM48K/9iXFserWOYYzLZtaWT0JVr0eTp4rrQhu3+TJbs/h8APO
         ReOlaYSIXkotSbFa6J2i521vBqpM9PC2ekLnbF0QjH3Aj6HWVGRtrxEl4eQyr/LY7eAe
         SS1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5mGCyNiRHuoilkExOhTtzeXlE//ZwGz9YMojcr/gAOU=;
        fh=C++BsWFsmaJxcEN8nN0Mlo9Iqng3XMyw/3NVhWZas90=;
        b=JS2Y6V7Q48q8HfrjeDILcCBS1W8f7zO3iBMeJEPvKn92FhcrVcmaahaRshIwTHWLm7
         0sMJA/8JjRZgjAmyqhoi3Am0KPpbLJ37jHbZ0LiA9AFtJ05F90AabbpuoIko5QMcOzd8
         VLWCU/xMQKlLpP119AQoTzTGlxX/A6PmtdXhx+Ve4BrJq9aW+Qp9HxqZtirPVNiMLE4Z
         fItD3wtxeU3GvTqC3KVo/PCZ06XuNQU7nSE0JDAu1dukS31T2qAB6AYPl7vSRV49mhG2
         2YrDC7voHOH5HXgZwPGVXE7x5j7k38FuRFc6BQZ4E8VnwE61VZKWqXeOO4KydYJDWsAR
         Rj7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265267; x=1797870067; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mGCyNiRHuoilkExOhTtzeXlE//ZwGz9YMojcr/gAOU=;
        b=j8qMwUT7xXkRJ0+L/9/4Pvvo67GnmqWMACGZWADGEERX9UATGzzTrqjyuUUbQXIoAf
         De5kSPOpxna5vlEtD16YET28DCKuMBeIs97eY6NyJVWp+3xN7jAFCr0Yq5l30HIPk8yS
         +1QFHVSyzhP/uMCmrAA8bHbmYR/UPlXoQ+kxIS+WXSH/fHMKTb0cygFjjZTreAtW2RM2
         IPe9a0ma0WBZSgppzaabcVNKr+sFPZLVHYXKsCX1GPv1u1F1g27lxjA1sXba8UN0fE/X
         Sq/+/8czG0c8nz4SkSm1QVIoQXSyewBnEJKH9GURkX2y9r7etbJi82PjHQEBkYG++Q7h
         uKRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265267; x=1797870067;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5mGCyNiRHuoilkExOhTtzeXlE//ZwGz9YMojcr/gAOU=;
        b=BN3q17kh44Co7ZqgWel92qnXUGgVHVmqxVrHa9HObB8Z1ZcKwcq3bpWSsV96sTQtZP
         b8xSnh3gG6t9biTFrV1HseJVRds2udbtQqnqLS0dFyLuWr7zowmDHH7Mx/Wy0EsALyzN
         hcnfsCAIkuqpsop07SvLhPAwmnEOMYo0H0424zpo+Uva/6ohBaLge04GU57ProqrL/Hp
         r5mdAlL+xpIWVfNaBdvrxCNZHMNPP0yZKljImcxtyChqEMxbha+GKn/rRH16Av533Nk0
         9RdO3dXrf42334RdZoFW1lL9dj/PbwIexNYcVvfmAMos/0CiClFbXmX6/q0hwkb7mNpI
         jM6Q==
X-Forwarded-Encrypted: i=1; AL+hErFrCuMeQHQ6skHP260CGhCgUFnMXpF3P48KJZ40w/KKbTInt7VyW8TDOZxXTK20HVFDCcbURbIHfJXZ4vI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5+I6wXBN1H6WGqd34GT4aoobbjEhUpmq923mWvQzqcdsms/k8
	ItweiJkUuQRmQ07v5c0CMwuwgMyixN3/2Q4pml+VngZRql/5Pao6JuVUgcKnHTcyNZVPbGxOczA
	lSFzm6ukW2qQt9nWIwrpCbXzfovQ55h8=
X-Gm-Gg: AZFdTZcM2PWLPyPZ8oM9as7AzKNwSSn4FH1ur8K3QahvgrOndI7IIzhouDjc0Je2fmi
	hIRVug0KVNcZGbpvsbzSOCyn2to6Pk/yuria7cgOCIWu0CNWMnuKgbbb/7Txq+nSDOWkP2ZLwSJ
	LKvL35klZL7In9QwB6PdzXM9kyVWZ7XfoCpy09WVElFxqNn+cE+7HbaICqOAJUjX4QS99eizbru
	aOhj56Tr6c+u2I2luu77P4LqQTO8hoTEMgzyQXL1mYtro6T4EXKpYp085QLi0cO27h/VxQgZ9Ky
	B1PN9bfzc0C+NYv0QJZpo9BoykifGA+izE848j041dPdlGT/GMyMUlAZFuzlhcYoZPp0XX+GtlG
	cM2N9zeB27HG3qZDiEXdrqSqtfx3y6jk7+jkpxgZLNa1N1Ev1qm5YfcwYDUERHFCSEi13+dKhHz
	WZKwHg7cMOoTc+LDlijAZ7+8Xhqg2ECb7OJbhpTPOblubNJ+VJyAwElTbpAitirqtt4JfayjSiv
	eo25zb8eOGwsMRoaLoT1v64TLxy8tTXq3bKjQ==
X-Received: by 2002:a05:6214:401:b0:91c:74be:97ad with SMTP id
 6a1803df08f44-923fc20c536mr137042586d6.44.1797265267166; Mon, 14 Dec 2026
 08:21:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211163351.63686-1-ms1qaz@gmail.com> <20261211163351.63686-3-ms1qaz@gmail.com>
 <20261214105409.60cc0af2.michal.pecio@gmail.com> <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
 <27f4072c-cd93-48da-88ba-ebfa3281f8cb@rowland.harvard.edu>
In-Reply-To: <27f4072c-cd93-48da-88ba-ebfa3281f8cb@rowland.harvard.edu>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Mon, 14 Dec 2026 17:20:56 +0100
X-Gm-Features: Aa3M54qk0pjQPgw2BfuqpGgYgh5YBbHFJzN5ewYgDOp1_QQEMYWygnhitp2GPIU
Message-ID: <CAJVRaEUc0dVvgOXzK_DhYedUOrQKmpO2vCTvaQPbpMxU3toopg@mail.gmail.com>
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison several
 urbs at once
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Michal Pecio <michal.pecio@gmail.com>, Johan Hovold <johan@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 10:46:09AM -0500, Alan Stern wrote:
> I don't see how that last fact is relevant.  Skipping some URBs or
> packets and then delivering later ones is a bad thing to do, even if
> the driver ignores the data in those URBs.  And what about OUT URBs?

Fair enough, the helpers are not only for these two drivers.

> Actually, I'd really like to have the unlinks done in reverse order
> starting from the last URB submitted (which means adding that extra
> argument).  Anything else just doesn't make any sense.

Before I add it: usbcore already knows the order, as
usb_hcd_link_urb_to_ep() appends each urb to urb->ep->urb_list, and
once all the urbs are blocked that list can only get shorter. A small
helper in hcd.c could take the order of the array's urbs from that list
under hcd_urb_list_lock, and usb_kill_urbs() would then unlink them
from the last one submitted to the first. That would be exact for any
submission order, including after a throttle, where both drivers
resubmit the free urbs in array order, and the callers would not need
to track anything. xen-hcd and oxu210hp-hcd do not put urbs on that
list; for those the remaining urbs would be unlinked in reverse array
order.

Would that be acceptable, or do you prefer the extra argument? With
the argument I'd also make both drivers resubmit after a throttle
starting from the urb after the last one submitted, so that it stays
right.

Mateusz
