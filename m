Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019686;
	b=1GVkJ/drml7WsFXoNal0ijnl+6HyWURvC5Fc//tj7mTZfvv5zLd0L6K6qG8pl8H5YZo+
	 haQdqs2VMUvM90FaJW0RjQlglrCfHX/zx9L+1qdw5scLzFhmMgXQSrPiGijZfjcAr0JmY
	 oXqgwkoIb2QvSj4J1ZWareAGZ4iIgJa15LmLpxAuMtk4ejOtQYG2hxZSo1viTX8zeHCbu
	 L2qAZom7yN+jMt6XGIOTdq6xXoK9Bo92Awt5AZ7Yz8x0KahH6pOXobR9FdUyp1m8zD6aa
	 lSZ/CSiNSRC6I8SnudG3tDQQFxeXMk4lXlAYcq/Rpzqi94yVOGTQn8IWzVHl0gow5dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019686;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=el3ZhSYM0zTy3FlBTefjGYjaXdh5fwbOwpLCjWKj7jo=;
	b=yJQhz/1GPkzL7KMgusiIlaSfHUTewR5CNhV85FYFg73KqK1b8pBPqzmo6zJr3DxrktDx
	 K+Kcy4CgCUqA9ivp6KuUROSXrr1VuDx6BiwLc7JyI4bFXY2jetaqAqrmzC67lC9AfXyWI
	 yyWmr2dGxX+4LhbIpw10d2dQCAg5ffk/QFUSFhXJs7JRP2qY8upCoEfVIW6vO/mnT+wYb
	 QZmpNZ3IK3ARatNifwbRDtoQxS+VFItCbZUpAHrMkf322OYNTPCXg8n4ilaDmHPG+ysjJ
	 MT+EEyDpIrgMzSjO41c1LBQyxUGU7GQqJEVtBa/sKOClRrLKtRqYmO2z/FLK4Seq13w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UEooLqVQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ahaqwibp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63CD606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63CD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UEooLqVQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ahaqwibp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797019684;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=el3ZhSYM0zTy3FlBTefjGYjaXdh5fwbOwpLCjWKj7jo=;
	b=UEooLqVQu6W0R8AUbsZ9JHTyZvWvv64mA2L1VLQxYfnS/Y9cNKK7+xL46baJAQPnlCgXVg
	8/nFjz+UZ5EFwXxvHiMiVBbqAX07IwBdKgGPkwj244kjlw1dPCiR+6NrtJ/dOXv/yJAlw1
	im5bLN367eoY+CNKFoy6yUMLMR1x7ts=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-480-aGDcFJMjMherGklm4C2NKw-1; Fri, 11 Dec 2026 20:08:02 +0000
X-MC-Unique: aGDcFJMjMherGklm4C2NKw-1
X-Mimecast-MFC-AGG-ID: aGDcFJMjMherGklm4C2NKw_1797019681
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1729930eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:08:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797019681; cv=none;
        d=google.com; s=arc-20260327;
        b=N47RPj22u/3FRdUAuYh2lkd2I7DErPuvn60JcorbM29pwuQnKjWZ7X1WzHnHnMQ2YU
         pfGiVYRA76kNBU/jzu4rbeQy7R3QK50hcewYv70t9rprRwd/Cnq7kckBaUQarQbFeQM+
         wQTcKWJUHNe8I0nCVtkczwPhqADF4HEEIi43D3HYlkCPPFZ8ZaSXqWq9GOSRs/2wcq7R
         oHIB/n6uttfW9r8S/teT7E2e1fUXPDOlgxi545Q1qM3SBVJDC6vK2hCud/g5+UbduVwf
         52W++HvDuY+0W9ccWeM8zg33aAo+6mzTKY5sEbUN9PFE69zIYL0tdk65ZSdgWhQq5aeH
         q/yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=el3ZhSYM0zTy3FlBTefjGYjaXdh5fwbOwpLCjWKj7jo=;
        fh=Cm2uBGtSl1qS7J7ET97qiGQrG3auVMJyx8585sysYKE=;
        b=ELH+KVMuGvx3MUFRxkzPxINt7JZ0vlZ+DQgF6VHYI4TyMpKBJ+c4pSr+1Ol79l7slK
         2pR8fZqcw5rzRF1mcFWDxdgS5unx8UC/8muZ7ttx0RbwQvDznIwPi7SMs6kdhT00q3l6
         XL6OIkrKQ61p2n7i6nMu5LFMmlUj7XtBbR1/Q/2TRDUf8OgWu8Ovp5YlTh99BoYV5tsO
         gSYuyiF6g9pcYSteniVn5TQomH+e/rfMNZKBey705/m7gP+vuKfpXD2uBJ6OnylfLzQ0
         /IMtJIVf/Mdj9b82kihEh7LzugIDhtssOlWuE+ELeMmrblgHRsKPzSXt2WDr79pS5SR3
         c0HQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797019681; x=1797624481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=el3ZhSYM0zTy3FlBTefjGYjaXdh5fwbOwpLCjWKj7jo=;
        b=ahaqwibpfRpeRs4qnrcW7KixqGI5Uo00IFReox8h+yAMTU+/RDeiY8Vi9jT56HjcJM
         dsdug8RnUU0yHGaR3pU4pY1cXQ65JSa7v77f3/gVx57aMYErsxd0NxVQB2ZIilnZJpSp
         fcPxe8gOVsfmMQmLt5CEtu8WkTrI4EO+L7uo4xnr+M6Vc/MpkU4+2ycbjcolCmIsWWQ/
         afEMx/ULIlri8GVtE02vWXWA9gT6dNnvFQR0lLtORvJ0XFHQP1vHYIOsgWhe9cd3Pb2O
         f45Y9vZrzih7L/c11b/X9WTEEyR+ajmU3J3Nl9BqbHXJhEj+WLQWKIBTn+mvhyxApFHB
         gsYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019681; x=1797624481;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=el3ZhSYM0zTy3FlBTefjGYjaXdh5fwbOwpLCjWKj7jo=;
        b=F9pOnQ9/nC/RPM7bGVgZ+rJ6ZuMw0Mhom+IexBsR8nSeTfrMaJv56czKelnR007k/o
         +BXaxxyn5uPwWXFbKlzItZEq48xfMXIwdfAfppKPmz0ujvaG63RwxkvzK/JJKhNBYoxm
         +02aMJoehRqhy2Co8NvF2aLSwxfSMFFFw7FTF9Hnts90lRAYGV5BGPLgCfm6xqBVbANR
         28isMsAD5W6Kl1V+nrGVI4Xr3p5cJwqCdO4lLxQ+iR4n0NfiS4QtWjn0xNbCjd9NxKwh
         RyY8+Y/WpM9JHf34b9Jnn+76/MhalMjbD4E0oLqA8s7+kUNKf8rb3xRbAoBdG1iJ+gAw
         zhKA==
X-Forwarded-Encrypted: i=1; AL+hErHkH/+WKudKqGhUFYc0eNf+rq62labVhRDkClC3iBUb7jaCYXbyQrjFqX3pngA0tYB7zlNBct4ugvma1mg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTZYA23k1Apl4HgNWSihv0hCguL2RuvVY8R55U6tgf+gx6Et/1
	svzTdG1hMqZIRMe4TMF7tcVisdRRjl/hBPfVhfBOVgz0mySoH23G9XL4/G0Ml+huGrUZWP08A6k
	mjwwPPTvNIw/si0gKt1nvOsda3tg1FO+B3DlywEzRCYfTuzqKrWBfZ1Ry1YM05fgxPajSy62kcA
	kytSRPytzauiofVxQFQNzGFbB6z5ekjndK7oB64pWZ
X-Gm-Gg: AZFdTZc36pH007/LimMQdITklrGLSR8E9vmb1BSUa5CyLz4chYWGFh2nzApTqK9vag2
	sMg41shJI1eAO0MqcUUJEdlK5h/z9HRuSpe4kwJd6L1HInzCAqjwWK9ykZEIcvLfeyxAKaVYCLp
	NQCRpJSN9B1d+9kuI+eOANkeD6jGWHyi69Vt0N665O98j6lB0zPDVP6vE4
X-Received: by 2002:a05:7300:6da2:b0:387:7179:2219 with SMTP id 5a478bee46e88-389e36b2973mr3908584eec.33.1797019681354;
        Fri, 11 Dec 2026 12:08:01 -0800 (PST)
X-Received: by 2002:a05:7300:6da2:b0:387:7179:2219 with SMTP id
 5a478bee46e88-389e36b2973mr3908561eec.33.1797019680812; Fri, 11 Dec 2026
 12:08:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com> <V2yVUVemvtahptwAkEJnIKSuRF39AkGjdwfl@talkjune.com>
In-Reply-To: <V2yVUVemvtahptwAkEJnIKSuRF39AkGjdwfl@talkjune.com>
From: Alexander Aring <aahringo@redhat.com>
Date: Fri, 11 Dec 2026 15:07:49 -0500
X-Gm-Features: Aa3M54rFFZ7XAtQnylMvzFMQJeWzEQk8xKZcATtrdfCe2ADlJqw35TmWPP44VRw
Message-ID: <CAK-6q+g9KnNRyUFNtGkB_WaWEfAP1LVPqz4WnjfxXF8ky6i+FQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] dlm: check the length of a status request before
 reading its flags
To: Mar Dominguez <mar@talkjune.com>
Cc: David Teigland <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 9, 2026 at 6:51=E2=80=AFAM Mar Dominguez <mar@talkjune.com> wro=
te:
>
> receive_rcom_status() reads rs_flags from the struct rcom_status that
> follows the struct dlm_rcom of a DLM_RCOM_STATUS request from a node
> with slot support, without checking that the request carries it.  The
> midcomms receive path only checks that a message holds a struct
> dlm_header, so a 48-byte request makes it read four bytes past the
> message.  They come from whatever follows the message in the receive
> buffer, or from past the buffer when the message ends it, and decide
> whether the reply carries slots.
>
> dlm_rcom_status() always sends a struct rcom_status, so drop shorter
> requests from nodes with slot support.  Requests from nodes without it
> carry none and are answered as before.
>
> Found and written with an LLM coding assistant.  Tested with KUnit
> tests on UML with KASAN that pass crafted status requests to
> dlm_receive_rcom(): on the unpatched tree a 48-byte request from a node
> with slot support, in a buffer of exactly 48 bytes, triggers a
> slab-out-of-bounds read of size 4 in dlm_receive_rcom() (where
> receive_rcom_status() is inlined), 0 bytes to the right of the 48-byte
> region; with this patch it is dropped, while a full request and a
> 48-byte request from a node without slot support still go on to build a
> reply.  Not tested on a running cluster.
>
> Fixes: 757a42719635 ("dlm: add node slots and generation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mar Dominguez <mar@talkjune.com>

Acked-by: Alexander Aring <aahringo@redhat.com>

Thanks!

- Alex
