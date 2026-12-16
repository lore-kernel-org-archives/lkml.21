Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413848;
	b=yfdDRnpGo7qrN1/dOFclZiZGUqdYrKaLi5X/NOQcUHbNU/7k7sC82oZG8x08OP4IMmIf
	 GV0vSO1/vASkJsTSZq/yO1yV9zFf61P/7qJBmMEknSvKQrgb+Y9eFkp+kRkEe4JmqbHsD
	 W4HS7qHhENl8N8jZtnX7Ei3uQdyZrBDf1ZckQ4Qfl37qJX7KHBSVFQkk6gwFx14QDPxML
	 3fjKumkbW4NPGe70dNh2+4Uk7+pnbnkmHXjB9sewuvUidh4hAnQNJJ/gumsl53kvZtv+F
	 GOvyO78pg8uPJLycVQPDtf3U0PM8tFjTZXM5dXALN05R3VQzmKMn8hw9rHL2GhM7e5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
	b=Tpwa2X1Y0gkaQKvqkmfzKZ9xCEicbj2xCKgzv8aeJ9D3AQYI+avnAzcgXpEyPsixMaTy
	 QzK3YfFy02WD3xBh65yL5anBpvICHAihU9jnVJM6e0DJHtqq4BwTSjS3zWZmmHZcvvyR8
	 6vKytBD/C8sJi1PmVIDLV4PmPqBuBHQv6rQ49NBnYf8O63FQAMELZqsQpa/smqDXRVhRB
	 UwvVCt+1iNXatxN75MOlkQbgf+2o721Q2t2h51kEn+8JdqsNKg0NswRox933Tj57BPgUw
	 yBUoNZMdez1kHgfvIN6dzQGBrSDlZtVnhcZzHtShbgtXbsGjsc1ssYkxVmgXgfR/Yag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z20lqWm6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333CD606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 333CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z20lqWm6
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f146d5607aso49845ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:37:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413847; cv=none;
        d=google.com; s=arc-20260327;
        b=nfRSGke+5Fv2wEfSCIGEyTPNu7I1oAyhg2xStRB2GoFEKrUmo6Z5jYmMG6ylUjC/xD
         bGtQKzXnSEh/b7VayK2ci6GwFlj3nusUlDA4J/W6Z8+oWAnfI4Kf5nqwI1/nBVo/FywA
         OEcQU4A2oZRpvMYxbZ6kztVLZa9H0oRr5WsnUC4VrR0hcOLbK58a4868z4AtNihbojii
         ZvvTyfMraBz21ZNev4jdJOC/isWBk3QA5RiF2FbooZqeJu1sTDVfalBRv9/1l6eXnS16
         dxCVHlP5igCl1SU4p5JaXNHrV/PujpEVbL75WwnHJUQI5g9BrKBitx1ycsrs4ibB0LKW
         aD6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
        fh=vCJ5u+q5m9sZsUSOx1DDCdfTKV7YA2/cnvVvxnufF5U=;
        b=QqLQJSs9iGbcw4y/OpLpDENZQ3v1OpKm9j0nxKKYj8clZNH0lSCvVjeUGFHYnDTY4M
         Lq+SEZkehE5eQWkj9f5BpA/UnpAlPeit6SHzs/HmS68n4rQe/5n0oguJKxIUhLU2w6BW
         RGU0kA8LpNscQpvNSwtPxetBf0aYh8JT2nTQHTrLBNh8j4nRZj1/9OHdfNIVhyImwrCT
         zqmRute4FPBuIOsZZD6ggVMDF+QMUwqoUb4oysTKbpQhMqb+t7xaN77ENojV8aSN5SWV
         qtMHzykGkqgWo6UFEsl/d25MrJnRUh3O0o3rEksBUPdjDR3Q/uFZDq3YrVuY6DYsNF96
         YQ1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797413847; x=1798018647; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
        b=Z20lqWm60uOgcwEoUSHFg+twcVXmxrTkN3ur1oir22enVnst3sEg23duTHzK2wcdO0
         MZ2GL7WNtkSMFBIWH1/d2KCDCODL8nD9vEGow+xs+q1z5YnNjY6g0bRGNXeKBl4+CQIK
         4YWnAu/fszWtTtR0PFA1Ue1eD4xql+ThkcV92ebiM/0UHWscLMcZI6+HWBAjPIpNp7b8
         XX+WRPUQoWYx/wPCa/EJhVn/lCVmE+yI5XyugNtIASm5ozZm0yzf1YmFGQ8vHNDRO2NV
         pOswTzvWdlJtLNKdWR25a3VBoPwPbv7x/0EBlCo8b7s5SzHY807nZhujcrkJa96jdQvh
         ZmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413847; x=1798018647;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
        b=s+e9XrwFf33K6DtdXdBU8ZQP2bI8JdzC+3xagYVq5n1Ull7cx28cKSyYTh1Lqvcv6/
         eLvTHMD8957woj4lhdV9i6Ut9DcmkUi4pefXWtMVn1EBMm0GDBgBOpqF2O1mSe49Y7wz
         7lmpEWY3pUQDWUFgOsz8sRd52zBvY7F9AT+aOioJjDXkaflSmAcSF06EZdkhxnJVd9cX
         5mQZcUCk3N7B3gfjSHR6RQ60mxxHv24BKxQA9NeL1CCN8yZSU2a/RMtAcKCNCK+Qptr4
         I3uHPeBU1R5++eNj8emuxxw7wYALPUpGnOIXZrCs6scZGWwOtxiRIcxcxDGWSSqlpIEX
         yqfQ==
X-Forwarded-Encrypted: i=1; AL+hErFY8W/JZqb19HnsLby4/ak0+h1fbg2WW/tA7FQkNO9SUb58zLQOedO65uT1rTO0tlWJAragH40uvqcoaFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1+sFkY6V6TuwY8BPHwf1dvl+EmCi2uAk5vFVLlG0fsnbmRwDs
	JA2S3uMW+9P/t2P+hBqo14X9ys9Cb2JuIkpBdMwH//0HVMEoDEqCQABkcET2yGYh0Xj2K9iZ4kB
	g99ewfGbSALfFyDnzmLbIWD+7UZ7XUWaOjh8xeU23
X-Gm-Gg: AZFdTZfIKt9SkqKuPGeMt7yjfPeV2RyxLCB4CgfosgDqU36Be6LflAMFnZjNtDPMpU/
	n0P7MiFzFJme+tSEa7nkHQxbnygXBrWUh+c+6ndzFQkJDY50bZkfKtTYXDo9Omts1fOeBx98p7W
	OPz3vLi8fl5/Ms4G5otiW/tkcoPT4P1+MosK+NA6JNYJP70LpCp/D/xdPvHFrt8UE7YRQes4kIQ
	qtEvSDjLKb1PQhGwsLLLso7Myh2ujgwPt2QDaB7CVLYChotam6FznXSP5DS+GAKI+7SThp0rMWW
	Wpb/hfKO95GIjGHAGZk8KGdpkFKbGVOzeHgYyp990y/bnBrSvTM2HMHJ5OgA6saVDY29rBA1cDI
	DBXFgLRzVKKKm4uE2zPGqEZ4S1hHDDDzkdx/XYfzu78ExKlhxan/kio6kuWL5pknHTnrmjG2EAl
	YPxGSOwlHjqj/Y8WfS
X-Received: by 2002:a17:902:dad1:b0:2dd:8958:f8d5 with SMTP id
 d9443c01a7336-2f51ec7cbe1mr2564105ad.6.1797413846848; Wed, 16 Dec 2026
 01:37:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-5-stani@google.com>
 <DMXO0JIUCNYA.1940X1XHRX6SF@gmail.com>
In-Reply-To: <DMXO0JIUCNYA.1940X1XHRX6SF@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:37:15 -0500
X-Gm-Features: Aa3M54qdrcR8i7KeU2vccoy4ciDEfSS34hBqPhTNglaJy2neWQyxRJACj8HWPR4
Message-ID: <CAMGmCKfFhi9jfuKeuKW2YK-3HKHqb9WGss=srOUz7wc0AGmzWA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 04/15] idpf: psp: add psp offload initialization
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue Nov 17, 2026 at 12:34 PM EST, Daniel Zahka wrote:
> On Tue Nov 17, 2026 at 9:55 AM EST, Stan Iliev wrote:
>> +static int idpf_psp_set_config(struct psp_dev *psd, struct psp_dev_config *conf,
>> +       struct netlink_ext_ack *extack)
>> +{
>> + return 0;
>
> this is supposed to enable/disable PSP Rx on the device. It should
> probably either do something or have a TODO or comment explaining that
> the HW doesn't support disabling parsing packets as PSP.

Right, the CP has no command to enable or disable the PSP RX processing:
the device decrypts the PSP packets whatever the configuration. The RX
datapath (part 2, not posted yet) applies psp-versions-ena in software
instead: it drops and counts the decrypted packets while no version is
enabled, so they are never delivered as plain UDP. v2 will say so in a
comment here.

Thanks,
Stan
