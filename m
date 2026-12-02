Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232169;
	b=0LrasSdG45I4Aj3pbQxYLDrnpdRWTwzQfVoFZp4tvtO28LDan+0ZnnOaOVYWhM+MCgBj
	 Gw+F9bA4kcFQWwXvHDATjTHlBVivtWjuV1HibEuK5j0gRUm2oxG1x4kHWGb/dK4GTBLzX
	 QJR5mvXZ0TY9K0o3KgkzSExka6NPnYzlpmFvuBMBFRSEqW3gHnnCMzEhNN/iSn84bnL+G
	 uQKdz318y1pQtVdah5A+dDQNIwCw50yErwgr9j1qT4Vv+40rmlLVAwYWIKSr7rJF0rWXQ
	 mptermpGLi34hQaZ+VK9zEA1C7sEK6/XgZMLTryul9bT8F7YyVXXwMGm18egpH9Bk0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232169;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
	b=QgTAaShAM+Q9OdQREX2MmxmamJg5mMNB1IhNr+3cVmtQBQzWjHJo/PxnUHYgu9dIC21X
	 49dWOzUNdAkvPQWGA+w6K7oK4zBDuASBE0npXZQMVODUl8VZXHZ5rBWJdv/UwgVtxLMmo
	 kgJr/R7zh1oTx8d7MuCDQVkPMhNW+rpPUcEtgXzAboKFxT/GjqdZA2PZ7f8x3spzWpL07
	 A4s3G8dvN3n1ThcLq1ON2VajpVR9pOSWx5lBQD9nQqTr1qXzg5g7x4OKlhcDmGJ7/M6+q
	 bgKfNGVwQn3HR32RIVkzIhpPuocLBvd2zen5u86UdcKqxH7pKk0YKoQfLNNaVmtnArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="e7m/k8rK";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dg95hWko;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FC6606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e7m/k8rK;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dg95hWko
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796232167;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
	b=e7m/k8rKqFSUW9zlJaPId9dRoCVSkGRBlXDKUw9saY55N6GrQtDKJqn2heJ6hGfFxPtsrX
	auZCke98qL9vRF51W6/H03t6YjqE1p5n1zZVqRXe3rMh1gn2Cs46ghinUBkmPULTpq24/n
	uACkBUUqSMfKzEbeCwWw2we5Da3O1Ho=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-673-KXTNeuaRPlG8GIJqMN1-8Q-1; Wed, 2 Dec 2026 17:22:45 +0000
X-MC-Unique: KXTNeuaRPlG8GIJqMN1-8Q-1
X-Mimecast-MFC-AGG-ID: KXTNeuaRPlG8GIJqMN1-8Q_1796232165
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb67b2c00cso231405e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796232165; x=1796836965; darn=vger.kernel.org;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
        b=dg95hWko7ZiE358QXa0Lji8MtnnTBoaUKeeIzWLVNwnbxwb8quUUF3VtpolPKscjCx
         nMY0oXBwMD8xmwjSUk2GRyCaROEs29F7dKVBmR4bRPLKUCfQ4VhDIRx5GyLSMlWgPuHI
         eGIwSQfuI3P2k8hynsee1EZ6DM+KNvy0Vb5MJk7/UQyCYPJhDd2GmvsGPdzZ9c83szOT
         MF3xg2FX08MDIpNDhvjI4DAsyIxLDvuENYEY/WxaGuwd0vRtgiKA5oLA1ruhjWHlgfpe
         15cgecyzsH5CeiVsTV1YisD8qWzj4wZKQAlumgIowi8pfrOGw7ik4UhwbDn3ehuNF7Ix
         bnVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232165; x=1796836965;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
        b=1oJmuz+8f4P4AUWUlz2UYzwr5yeb6t/wmSRekuPTH+blGt5l5y/ezXMxloomlHt8NW
         jWRdu5/7e5pOIvOKlip9efXmNtx1tTloNGWXDRFALaKYtbZbbhk184i3QC47O0ywRnl3
         0eI3VUFnElKeKjjVkEur08FkVY3fTAQT+Tc25rPNMbfyknMCAIdZjmnaZUIq8NJWPmlz
         OQtLzt9rRROKk9SAgpDuKnw4z0iEVNv8FYtrMkx2b1aCCxg7uwqYH0z5p8XHaONQv+it
         l6xlbEKOMw15xz+sw2wWYVzlB/RMrnrdHDItEwuE40nildQSoKun3Qie8SUpH2GgGB4x
         cfFA==
X-Forwarded-Encrypted: i=1; AL+hErHha9qzHBYK+0vdLt1G0FKCO9wROkwRXGWUXk0z5S02+SZZpT19m2MrdTgNVa77258L5EmuZhiSOkFsHKI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kqT2M4iZ3yZvQtDiA6+vRJNSN/z2hzVpMUlL43lnYWV47HM87
	DuKRPHaXp9A4s8makjsxPJiAFWzcK6TGF97DGbHIi/bz07K/7mrgU2frWa/p4CXMqhOFL5rVvzZ
	dMPovh4mTkjgACWD7vau4nAAfW7f+uOERmdZwlI55il/kp6ndksF/bspfjhoibyDkHw==
X-Gm-Gg: AZFdTZcteyzlFVCeJc64VkcpIutA3EbcBPCVB5cfXeXQ3524UZC/z80Kkb2LM+YFrMM
	GwzoQp/tydwGAD5Oj+dZwPVKZSByZ3qrRW5Zw4Oe1XJhDDCsM/iqKM8TdZovQSU4mNlLNbQ+DUU
	nng69gNt07bBOlSCFd/FnLym4Z5KSNYYJWRJq4wQEL5W1qKmUAn+OKrkVOCjNR2n36Dbsmv9d7A
	0g/SVIfs3vdRQpihTzYXWrz3CQtdSe8Pr79J6e5mzaVAG0wHrb5E5qhBegFBMHVbXswY08BeIYP
	Na5JQCQ+9ckGcv5QZxfCnoGFi3r8I7Is/xr24gC0HskqkEHgsLRzdOAFoZVOxJPZVnbjmxmrwSH
	IaO9N9dB7NC9FZiYGiZrfm9ek7VNfaPxDyb1ZmQUS/xIDO17Exi5w02aIwRZtWmIoDirS3HCoyM
	+7sW0=
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr32645635e9.14.1796232164774;
        Wed, 02 Dec 2026 09:22:44 -0800 (PST)
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr32645175e9.14.1796232164403;
        Wed, 02 Dec 2026 09:22:44 -0800 (PST)
Received: from aconole-thinkpadt14gen4.rmtusnh.csb ([216.212.39.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm1646865e9.13.2026.12.02.09.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:22:43 -0800 (PST)
From: Aaron Conole <aconole@redhat.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-trace-kernel@vger.kernel.org,  linux-kernel@vger.kernel.org,
  netdev@vger.kernel.org,  Steven Rostedt <rostedt@goodmis.org>,  Masami
 Hiramatsu <mhiramat@kernel.org>,  Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Ilya Maximets <i.maximets@ovn.org>,
  Matthieu Baerts <matttbe@kernel.org>,  Eelco Chaudron
 <echaudro@redhat.com>,  dev@openvswitch.org,  Adrian Moreno
 <amorenoz@redhat.com>,  Antoine Tenart <atenart@kernel.org>,  Johannes
 Berg <johannes.berg@intel.com>
Subject: Re: [PATCH v8 3/4] net: dropreason: use new __print_sym() in tracing
In-Reply-To: <20261119155133.355849-9-johannes@sipsolutions.net> (Johannes
	Berg's message of "Thu, 19 Nov 2026 16:48:43 +0100")
References: <20261119155133.355849-6-johannes@sipsolutions.net>
	<20261119155133.355849-9-johannes@sipsolutions.net>
Date: Wed, 02 Dec 2026 12:22:40 -0500
Message-ID: <f7to6b3y4v3.fsf@aconole-thinkpadt14gen4.rmtusnh.csb>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Johannes Berg <johannes@sipsolutions.net> writes:

> From: Johannes Berg <johannes.berg@intel.com>
>
> The __print_symbolic() could only ever print the core
> drop reasons, since that's the way the infrastructure
> works. Now that we have __print_sym() with all the
> advantages mentioned in that commit, convert to that
> and get all the drop reasons from all subsystems. As
> we already have a list of them, that's really easy.
>
> This is a little bit of .text (~100 bytes in my build)
> and saves a lot of .data (~17k).
>
> Signed-off-by: Johannes Berg <johannes.berg@intel.com>
> ---

For the OVS testsuite part:

Reviewed-by: Aaron Conole <aconole@redhat.com>
