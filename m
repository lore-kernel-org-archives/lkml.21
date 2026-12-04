Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393035;
	b=IvnNJw41cdbOrTEmpibG3eJeHT6+UcZ4JNZdmE1SmKV+F2sTT+fZ2KSNUwFCt9DQhqxJ
	 m6McPCOET2iubEMFqN4iip9Ab07WEKTC4JwOmap/LvPDe97eJn9dRMBRlmBrwdIkEL7Jd
	 aE40Gc1YM2KgSHjbBXvd9lOzEtbOSL6DXKOIIMxEtkjqHzmy+9WdUf6y5i+QCa60FfLh2
	 sHHFu5OS1b6gEbW5h3lpDtNvhR+jDpojGEN8gQE5pzIKH84tqfythuYYmvAMlY53B2HAe
	 WDQt2V3ceOl+U5KIwb3k8EOD0zJiUTwvnZ2AaZhzBKPNLs/3PwDXs5D1ohW5jSreNEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=gIho9HSfl4yDa1psi9BGvCyMhZa2eq0GbDZYVDzqQkc=;
	b=vAjmg9Y2df8zHWTzTor1sBchAe2fjyEJksXrnrN7s7FWZhfJEcER2sSEaqA8Dfq21F68
	 v/1mHnfBBxQJb5SUOo7P2rOzPnvblIuL2pKfAOst/ZYBwR50Wbfm6VIWNAXwp1My8Pphq
	 eCV/7sPi5EiEm1LtuyDnOVQBRNySjfWF0Ctljarf2WDyoMQymSTpgK90K8wO8ZmNRJ/dk
	 1aCH9gS2re3KXPL1svxOhNLI67dmoX92oGEqgImMl+eP3POy2BIsOXjmgKjdmqpxgF6W8
	 OP8Hb2NWpYBcctAkxUP3DHnEH1Sn/in/X+rty6gI0/o4c8AMNKhVPk6wfEQlBOEh8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kyletso.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QMbczsy/";
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F053606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F053606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kyletso.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QMbczsy/
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so865696b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796393034; x=1796997834; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gIho9HSfl4yDa1psi9BGvCyMhZa2eq0GbDZYVDzqQkc=;
        b=QMbczsy/YfEnslwAn4kfwngDlnRuNCLVnU2b0rl6p7GDPimVsgmPIb/jefIZnI41QH
         NHNQe81TfKsOmdcnw22G9jnSiSZ8Jyxbk4kgsuQj/2tJs6isTTWUBTBtZtOoio4TnsZ2
         2qtpDgPkcUNzmHha1y1kjyYz7FjBc5qgyG/irAKmH4e7BSnHT8edcVNacgRZbuLcL1bK
         fOs8Vp/uEwCwwOdnsZyCKjouOo+qA1aw8iV8CQZGKz9T6M/FWqZrxuHkS7CyrSrSznfJ
         mJJAkCuIxumsMZheDJkGMRx6C4YNBO66ysBB77x3Gf9O+Xqff3cxh1TJth0laIGb/Ih8
         5eDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393034; x=1796997834;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIho9HSfl4yDa1psi9BGvCyMhZa2eq0GbDZYVDzqQkc=;
        b=O24U3osz3rcubVe9mEIz2QN6qrL5cVr8ed5iWxip0d/dDqoqyh7CtgFrDLIPYW47TD
         nWKRieIVH8IrpTMBy7RTwqgn5krY1tHOXVRJUodbQKbjMcffXbF/ZzPJKtv33bNvMRl2
         HWDByr0p5mJK3xGgZxjPf6QxBrFz35n3Fzs+zLB34SpkplWHy7NXuK8IjG8cfKeMVujR
         g8X4a9ssiv3FBf/cNslKCfz9sJFR3j3fhionn65RBtXzkBlFNcYQadPGvz02xHPhbX4T
         C82eoCbUg8jASmHEuF7naMnukZdToZobLEVWwXzEpq2fBuk/a/yRBmw/eXH9IQ0HXnn9
         B2xA==
X-Forwarded-Encrypted: i=1; AL+hErHOOkfqiLJjcw+JZeG0jbjGfPGc5VYrf8PrnZbPeAebb+GNgTOlkkmrWAcQPgjGXGHZn+QRDZ0I3SYTdig=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lja0ihnrPoJs0SiMsoIMzBwb2MwxhMUd5sL/Ik5RcZSAcyL4E
	6TwU54XAFQRpMrGr1bvo41Q/He1A7DzXrLdlQSEHsJOAqcP0D9xRW16Y8GEW1PDGSK/psdWpjab
	XYHFH1NjnKQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from pfrg26.prod.google.com ([2002:aa7:9f1a:0:b0:89d:3267:4348])
 (user=kyletso job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:194b:b0:8be:8ef9:40e7
 with SMTP id d2e1a72fcca58-8dccc20b469mr3706435b3a.9.1796393034301; Fri, 04
 Dec 2026 06:03:54 -0800 (PST)
In-Reply-To: <2026120344-remission-sixth-d367@gregkh>
References: <20261013081549.2375441-1-kyletso@google.com> <2026120344-remission-sixth-d367@gregkh>
Message-ID: <18ee11f26aa7ad63.3137322e32332e3138352e313333.3610cf.0000sendgmr@google.com>
Date: Fri, 04 Dec 2026 14:03:54 +0000
Subject: Re: [PATCH v1] usb: typec: tcpm: Fix out-of-bounds read of the pds
 and pd_list arrays
From: Kyle Tso <kyletso@google.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Badhri Jagan Sridharan <badhri@google.com>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 03, 2026 at 10:41:05PM +0100, Greg KH wrote:
> Does not apply to my usb-testing branch, can you rebase and resend and
> keep the reviewed-by lines?

Thanks, Greg. Rebased onto usb-testing and sent v2 with both the
Reviewed-by and Acked-by tags preserved:

https://lore.kernel.org/r/20261204092129.3276973-1-kyletso@google.com

Regards,
Kyle
