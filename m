Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810996;
	b=xlLTVa9CtRCUfZ45f0mTgxFiTf73mQanqH3ZhsykJmwQiAiEUknzoeDnZF8Z4Vr/4Dr2
	 6ZMFhv+IBLQqhgfgcV3FmCwRGoCbBd3MHIaiE9GcwDpLtClXRI7GF8ReP98XaijGthlhi
	 RRFY4ZjlJkig1MjTI7+/vd6JbdEjAdLgM4dUSWOQlApsHCshBlltyDhFLnIPPxHhzw7PJ
	 DLRnefheCipkFVGLcVN3RkGE7ESrcgcetOyAUS052xy6D6JlHbnQOWOHEfdb1w4w0/Qrf
	 f7W7EMPnmaxU0Lc2IU/HLxp++3Wjp8BGMFLon1FvLvz+Ijt2lf1zHLVh6vhQ7W4i/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810996;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
	b=EPJt6IERMDBhZCyRd9Xgd7EP6zMrSJr45dWaW8VCOWb5pc1JQ62zAcC++zc2eqIg7sSU
	 3I9KpRmiSR4MkKOKqqF7XLCXuxrd9mk0QSiKv+lNIxor5FA4Q1bZoTgQxfU8ADU5z1GVI
	 qK2OiHRR3P+P7H02hGA1FjxZ5UWYx14IaMuG6CJbq3+dXYHQGj7aGENGj64f/w+ereFHv
	 DHZ+0WhcsCc3E+HXlx5QCd8mVAPXdaYR5fxR4OoGhbA+LJ2SMGTrdIz71VSJYzeNYbz4d
	 M+0ArwChPV+kLy6eh9J4JHpjK8TwaqH0rCGNt0rHqbOxlcgpNN2T0gTYhjXY+4nr42w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NlPdudnq;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QuSdORCm;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02300606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02300606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NlPdudnq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QuSdORCm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796810996;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
	b=NlPdudnqPp5kH+z/gfyF8tG0SFYUODm7VduLlcVpOEfmQXZslnHZCw5OZsYuqK+4D1YqMn
	EQvFgMRSEWtwFDG24wBVF/t20JN7z863bTvT/eFlG1CYJ2bJ6WY1BPc44p4UcKGNMFGZ+B
	tZf8F4w1RE8RxC9LbT2Z9Qeprn/5WUw=
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-436-xqRuENZAMxm9H63XbMMl1g-1; Wed, 9 Dec 2026 10:09:53 +0000
X-MC-Unique: xqRuENZAMxm9H63XbMMl1g-1
X-Mimecast-MFC-AGG-ID: xqRuENZAMxm9H63XbMMl1g_1796810992
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bb639459e8so679466a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796810992; x=1797415792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
        b=QuSdORCm3x7Nu2Xks49/ZVsQPdGThEBVguXJvosFuKfOMVRn6KZ+EkYPzjFPxkp5k6
         dQrRwCEo61DV0K6odEGD5KfPTAxgOs2enrmD+ANWMAAyueUfrpYJxGrkGRgoWe5lRvRK
         hlc3ljP4lQutonCc6llh/B6rcFcnI+Llhp88x44/5rAGm6+g6/gVaXvu4ZmeO5jb6j4w
         aQP+cYEr9WN1wBJR64H27K/QnMwjPkxlM7VXIz+WzdIC0ozomSG7azY1HoRluKvxCXgY
         EGdDtUXrz3shwkFA8pQrhA3DWSHS4NtVlApjzrK9AfY7dHG2d5pD7m0Lwvhtp1ctMDGs
         0SUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810992; x=1797415792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
        b=KWs/GLT+pQxOauOavQHgF1I4WatQ3iyhHksjk4W7b7dwfVXCrUv5AtOfNBD3DfyoM1
         2jw64ThFXge6UhzIdkHUWvoVg4ebrnoVzY9R35wn2IRCd0QWuE/efOZtkjimp7qBwbik
         FwqCFZZ6vf7RpqsaHKMBXYDceL2bRkcpy0xokrUk+F6Ki2viPYvTBWPe/QWPq2jsSUb4
         XIGyBUSsD/lH33lHUPTqtcVuD0/oImmih4i6GrlxXT6EevJPIH17bP7EaypQ1Z0PA+/I
         PHSlNsoDLIk9GH7Bndxq72UUXMTuKMmvVKpWRsQDB73AdWKdLr7Xe/WWi8Qn5/g1S8dE
         bh9Q==
X-Forwarded-Encrypted: i=1; AL+hErGjRdFanwRz4SnNNCOdtqVHnoAqVpFRROvx4gwjbifbVp+CvRsvnhHGowlDVtquesdglqZzu5xHu3MdDrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR3SGRsST5oBiO+Ibi1Ll8Q/NAIz/XxP+kBiZVmnSslSge80XU
	t31myDv0mzP72CWQFF/BexAwXu3vG1w9WSHVQu0+La3SWiLLuGWdKRErOxKM1n1fDPQ0PU8oyKN
	XzAshXywaXLg14STJws5LlJe+YUBP+5KBxzQfvUQTxAp6USB7NJegH1Apm2UcqujDkPGYsl2LGQ
	==
X-Gm-Gg: AZFdTZdx8BlH1bDcWl+VVxjXsE0RuyPrcoHcCGFOzY5K88E+LUeBEsh6OWbSF0728mS
	YgNQbEgmvxlLA8ZWuSpfAANJxSRwVuNLZMwnIgqNF69+6TIK6ws0pqM1YVoNXPq0G3czwD2bEOz
	Mp4dIPTr5pkaX5qIQG8/L2R5uUDjEioDv9KmIWB5rZvKXO3xpqdnolcwu1OHmTlie04keQj8P6f
	nD20BzJNPBk9DbMyUsDAmK9Y1QoO7AzKyJ2V1vk6KY7VoOLiX+kuvfShXCoEZ5x5IfiIAxGV5Vr
	EM7RcOV2wO3gyigUB8nObmHEuQsXNf1lDYO6Z6pM4fPUAao863gcfeaZqkACxZfJUKG4go/vlV/
	w7ioSavfLLU3Mgl/hseVkrKe/pqoA2AuoPMFWQMOL7VLGWunfH79RKwhlNMS2ST54hl2y1+4QfG
	5u0IesPgLslG0fZn/XryfCFUbRmSXUAkZnGkeMroxKZVBiJCRlrDTL+bZUtbKbJciNyD1KWNpDt
	vOsuPNLSrDSfuNWjSCvs90gT3uzFZgbDgfnN4JqO1OYoIi1anLz
X-Received: by 2002:a05:6402:42d3:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6be65fd74femr1264749a12.43.1796810991887;
        Wed, 09 Dec 2026 02:09:51 -0800 (PST)
X-Received: by 2002:a05:6402:42d3:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6be65fd74femr1264740a12.43.1796810991559;
        Wed, 09 Dec 2026 02:09:51 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660dc2sm574628a12.27.2026.12.09.02.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:09:50 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	=?UTF-8?Q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] libceph: fix OSD request re-targeting on PG merges
Date: Wed,  9 Dec 2026 10:09:48 +0000
Message-Id: <20261209100948.2591457-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
References: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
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

Hi Xiubo,

Checking the target tier's resend epoch addresses the pending-merge
case I raised on v1. For both patches:

Acked-by: Alex Markuze <amarkuze@redhat.com>
