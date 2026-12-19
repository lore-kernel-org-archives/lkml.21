Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694136;
	b=TRvBf6QKPfntUfl1tKQTEJGR6qTOp8Q0bVJ8lLN4lPXYMU8iG1p3kdIchYtdpr10mZ+b
	 Hu6jf3J6aoLn5+qG+khkRDUTrCS+an9W6g6N/9/i0sCWOAEd1ZlwYbtPAIyXSTCMHVlmq
	 5MVvJhjJM4i6Fh7ZNDmI3GdJIlwgma5VdfJYG7k03QB0dvj69Pm0PdOPYyV1BzFZGe8Ns
	 ssfuT+IB5h5j6wIk7k8ln1S5i3dEKrVhUt7lv5oUqaLyPQe/+UrJMw27k/PASyoX4BBr3
	 xhNtTyZ3bp8ZD+OvCqtIn5tghIixKAk2hWd6PtDR08J7qjQYzal1+UEnL3rStFyhenw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SxJ//fzedVJEID0FOnRHHY6Xrwghf9zBvLUsObmdvxM=;
	b=Ycd8E+4sqAq5mqREfwmgaYVVTneWonDlffsNLRMIHccViMxkjkupGaqo7IwTtqUbj4jo
	 ZZGZjE2JWD7d4IRTBu09B7xJIh9pWStOQKYG53R22r8gCp1eI4OHzoMF2CluMmRh2NmBO
	 Kjp+wAaXuhncPsE1idBBcmzeKS/k5UdA0EQ8UO1CYebsAAVRMBl8ykWVYfoZnIE073pN5
	 rs4O5QVAm/37UagJUQMDK3hwZoBgL8Px6FbQ5J+zeuwIixdwPaoycJxLTLjHWVEezlnx1
	 ZgS0LB1sY0EsaMYBut5MeIOnE2OmnXhHmGIpFsITjV2zqp1ml+0hZGuo4UO0o+uOBHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oHe/jpgG";
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E681606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E681606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHe/jpgG
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d32919a3so1580946d6.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797694134; x=1798298934; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SxJ//fzedVJEID0FOnRHHY6Xrwghf9zBvLUsObmdvxM=;
        b=oHe/jpgGhJ/h5L1qM1EeKW7RagPqKxt8hUwJ4HtPjJM70jE52V1glYF6Tm2avhaMVE
         RSI7ZPO6wRZwCtIYRSEuvRFkxgp2TxKhMhWT3tGt+CxQjIOj69SjcT+naJBYmYhdKr0E
         YNu4ccm0wlgILH1VTKXgkh4cl4TaB6p1q0wdgWexdL2JF+wuU5KaYkiiCUAgX09lvdbx
         xn8zSRBN8R/9qtwpSlwSqtW1jsfmne31pVj9oReXkD9xb1iyxHAoznnLbiq2R/0FLj/T
         otHFEN4iuC4pnnVwYLfkI5gx2lxFrMv7SWlSl1dBsziBPx0uPbJzcObXi5Agsjqi+z/O
         pOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797694134; x=1798298934;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SxJ//fzedVJEID0FOnRHHY6Xrwghf9zBvLUsObmdvxM=;
        b=u2QpRkFf5FoYcElLEwqPT2xO3AS6E+dLQz6HDDNNY9DKevTvs+QXEbFM8xhsbM7LRi
         TIre2pSPnav37t42HYcbAv4OFWYjNx4V4ayb7luauHo+BVeXbpt0Cm9qizy66RBzU7CJ
         r8htP/dceEhsM2l33HURMBpy4wJLicPQvhefasP/yYdlSls0sR5z+rICklRjp5IbQOfe
         rd67imqQ6bCQFmgzfOkhvmgyIg8SNl/JIRW3+sefacWvzDmSWfep/V5HG0rIE+H9I95B
         yPlffnAip5PbQv6y0bC8GXgsr52Y9dfZI2YkWvkNMsRVNpU7zZi785MwvmdPxHAfqhRh
         a5Bg==
X-Forwarded-Encrypted: i=1; AL+hErGY5tcYkRHPZDYn9Ph0mh83sHd4TRRr2Y1bEOprQJoe6yTqSlnTNedCVgC7btZH/NCfu5UrA9AU3rCE/60=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8x1S9pohRLaSXFszeSmeiEyjavigMxGNvLiRjzGLIOD4XzNvQ
	YL30+fBE+3cwgvW3NymPK0iMUbCp6gg6lMe8jtBWwTOZ4Vz6HDNnLNhMHfHecfwhR+hJYh6AwcJ
	G22cY71D5QA==
X-Received: from qvtm3.prod.google.com ([2002:ad4:4483:0:b0:921:db34:3254])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:d0d:b0:924:2ce5:2b48
 with SMTP id 6a1803df08f44-92471c1c017mr33927376d6.38.1797694134057; Sat, 19
 Dec 2026 07:28:54 -0800 (PST)
Date: Sat, 19 Dec 2026 10:28:49 -0500
In-Reply-To: <CA+TLk-6LpuYsCkHdUnhPJuL7ZaXKBMGprxWQJU2PgGd61oQkJw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CA+TLk-6LpuYsCkHdUnhPJuL7ZaXKBMGprxWQJU2PgGd61oQkJw@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219152849.667384-1-willemb@google.com>
Subject: Re: [PATCH net-next v2] net: dsa: mv88e6xxx: size ATU snapshot buffer
 and region by num_macs
From: Willem de Bruijn <willemb@google.com>
To: Hanyang Zhou <justiceupholdyqm@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Florian Fainelli <f.fainelli@gmail.com>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Luke Howard <lukeh@padl.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 20:01:23 -0800, Hanyang Zhou wrote:
> The ATU devlink region and its snapshot buffer are both sized by the
> number of forwarding databases, but the ATU can hold up to
> mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).
>
> Fixes: bfb255428966 ("net: dsa: mv88e6xxx: Add devlink regions")
> Assisted-by: Claude:claude-opus-4-8
> Signed-off-by: Luke Howard <lukeh@padl.com>
> Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>

This patch does not apply cleanly to the current net-next tree. As a
result, the NIPA checks could not run. Please rebase onto the latest
net-next and resend as v3.

-- 
pw-bot: cr
