Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728261;
	b=KGICQsVfoOFqf4TVzUr+W5eXoLcotSdDeK3Dwtk4+mrE2TC/LsYPv4ecfMcfoq7W4W1Z
	 viwFuMPxnOmdI4WvAZc+6SQ8iPdVdL4K9M+L+mnGeMOzliPy33iHbtqEu1B0XEXR4xmRo
	 eSy+aJnlCzbNl1AXPQK931VSJ+Du3yiWmsvNlaGBN4rYRXvG24FtnkMqVZfgoRcNj2kqx
	 oJ4ez5rrtQMB1AjiBLEvKGYQ3lOejLcT5XUjyz7ABVu/L9o63bWu4BSYwVnhX7gmWxdV4
	 XweqCr76UilFK88tWKR2WPRc85RZIKUHtSezkz51cy896AIZMYxGlQp9fvRQ0ctfBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
	b=KaIWZNFKjOxuS252No1zVV1BoZdZ6n5Bqji5MfbLo5CxNXXjmJbw5vM4nPqaQY8YLcsw
	 OqFt73DOS1bkcOR+QoQh6lbDxcAmp26QvWYL+cDAOAwSazAkDcIt6Cl77kHMEr2hC9hYH
	 iLlzeAalxyYQ3j32trPuwMAd+TfCm7TVfhVnxrF+BmdfIVdMNyXo6BORvOugaibHnwW1T
	 H1zn2aZPYfUWleUTl7oYQWdFKwON6YeJADiPpUfhLwiuZSsiAjUwcbic8lutUWYLGz1Rb
	 H1FnMn+3cX+dLmzASbtL/d7Fftmn8Lpad5KsURcu1ZP72xJXq51e9YtDXUSFak/AI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qG2y/GMT";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55344606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55344606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG2y/GMT
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so58472475e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728260; x=1799333060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
        b=qG2y/GMTduQjzhoqsT72lmcIbE1yqobo6Ajghm6lL1hxdv2inzBN3ZAzkgrmh03q0d
         ybZaxlLVZjx6Nk/+cvcM0E91B5kd8FivqCoBJFaqkwV7DLLpDiLcapjAqE8IvktKlIih
         S785TmsWw7n6XE/cHGVxTAWoBr+c3i69YtF85hxEW9os2+j6NV0oxlgrZfC//nTDwv39
         WgxSGOqA/Wyi85vVcI5oGFHHmRIZsWFLUghgIzQddNVl7vomS+bRt8BPR5RZetDaB0BX
         WStCB338ViO/PBu04FEhW62xd/4MsTq8o+QidDgtptyf1R/lMrF9B8h1KA9u/M63bBtI
         R3IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728260; x=1799333060;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
        b=hapz7WDuz0rf67fQ3Lsy3tPkGMiv+yuVE7xCUzKoaav5Tcyn4vUDfQpFyATuP+w/oD
         aj/So+8ZhF6QXwCW42WXDapVusTkGbFhYYZ+9NvVjButp7cioNG+ZU2wpvQwqXNBfOG3
         uV7eYaCpETQURm0m2Ii8cvL/S/U+w2M3CKuTDWR/I/lLTbol0V1H15i9pVj7efeIos+c
         v5l6+vdgmI/Qiqun/nzBKbGtHKvUi/aeAIY3A+QcZVDzn3SiLhIFwkLSRjoBdBz+nf8n
         vRQZHSBwSZjuAPKInv29ZVNnNQv9/yxbAnPvHNJkiti7x9Uqs9xCSbWkIYPs0Ce+gFrW
         zsyA==
X-Forwarded-Encrypted: i=1; AL+hErGST88is23ijG3tJshze874c57WnCYSuLgvyfW9K/D116MUSank3G+KTSWI3mU0g4bum9IJpUdmkTmhT54=@vger.kernel.org
X-Gm-Message-State: AB4q+uFExrWxtbiruRzsxN2y4OWr2RPLorDQjiUamugI/j5sGhUw/IYh
	P6MVZ/wr71nIoL1I4XDB3yjINxFheqCbj22rrr5LhTUQYnbZV3t6TJry
X-Gm-Gg: AZFdTZcAfZ7OCCZjlZszTldoOGEpp9DhsLyp+awuSUeVBS6ntqUQ7NTXj9aa0E3gcPL
	DUy21CwYIxa9gPWMmaFBY3r2OTP/AgNcBH8xrS0ulTMch00/JsaUZV5gyhBiuF5JiPJBtGv2FQY
	F8Q19roLcQyTwyN/iFVlGEBz4Ddjn5vubPDhqC/2+5QHjepwEU4q8RaJ3eopFTIASdjQ6D4GkJw
	qPQnCBvV3Dg8fbuZdfHoiHqbpc0m4g49BJcfMyKQxJnPdd/GDFNYRqk/2SZKXO9waqHxGac8YUf
	mgh4Ph3DiNJHh0J6CARZtCqSLOU26YScRm90uWABq+epk0899VhabVvrGYBhizgLAmY7gVQO1AE
	/F3u+zjAYIGIZxsXW2CuR0OlUgJH63o4bRGKEiVShel8zWOhFrAxn2p/n9WAaSrmqm/IY4xi5Dp
	/vUvAZHfWdH5Dbg4cZwhzxdr1QI108OGulDiDAdN6f3OIK1IGkDkJqNTCZlHLT5uVmufZ7EL5Lx
	NDU2TCkQSTKZJqaanVfUzdU/A47+weZfOsDo9+oq/wnUwEx2FhYJJcazKm5VFflpn9nJzfZIXOR
	zZxA5s/3FHxT2f+TjJWteWqXGXaTJpSiG9gmecxNZwoAMY8Clz9RD8BY8lh3OSg9k/Z99zD6z4O
	Cq0B1g0z0zq4y+G4l+9AqfbSBWK21wr/VoLgnTjAw+kwISrKFsaotmQ==
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcf85b852mr462694885e9.2.1798728259676;
        Thu, 31 Dec 2026 06:44:19 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm688759985e9.5.2026.12.31.06.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:44:19 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 8/9] tee: optee: bind RPMI services and negotiate backend capabilities
Date: Thu, 31 Dec 2026 14:44:10 +0000
Message-ID: <T8-RPMI-review-p8-3c0f0da2458f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-8-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-8-975b574667e2@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Amirreza,

> +	rpmi_tee_dev_set_drvdata(rdev, optee);

I can't find rpmi_tee_dev_set_drvdata() or rpmi_tee_dev_get_drvdata() in
this series, in transport v2 (the one the cover letter links) or in
mainline f69035c81d74. Do they come with a newer transport version?

> +static struct rpmi_tee_driver optee_rpmi_driver = {
> +	.name = DRIVER_NAME "-rpmi",
> +	.probe = optee_rpmi_probe,
> +	.remove = optee_rpmi_remove,

There is no .shutdown here, in struct rpmi_tee_driver, in
rpmi_tee_bus_type or in the transport's platform driver, and 9/9 doesn't
add one. What should stop the async notifications and the signal bus
before a kexec?

I only read the code and haven't built it.

Thanks,
João
