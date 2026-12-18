Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615771;
	b=WqJ//W2ICfU8aWcjt1QBakMAulDEuVrA86qUwQ4cTu9fI45/VimzLSHh0NHkF4rU1YuM
	 1F1G1c/n/6nADF1jBgUA54qeA1MyQwEfFVWHsQ23u5J3EG7ilqIjFUi1iSFSEUCz2oBPF
	 o6SSRX6v85Jk5FhgooxQzerUTzylsFfie8v7fMd5MbsfkOd+eRWUpjTamZOX7VyX4t23n
	 L7uCG74j+vKc/z7aSlsYtyCF9YMG+3W20wam9IjkzavwqQpS3FPtXsGMuFe5WAqnjO8rW
	 d1Ked7fUXgFLlsg9ncuxRAkGS10K0jBZJf0lXlSYVid2EfQgBoU7foirCSXKY1C0UOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615771;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=izIyMWvl+bDgEr1zspJaO9vnlw6aLTMA++qnBQZS4gSAjv3g4RfWuCQqAVqp75c67+Qb
	 WXIPtx7i1tJr+odxTIRH2d6yHRK1By4Pgrhy52L1OzAy2dMMCQirq1G87AM9FE2jXSwdX
	 QYUigOx9Abh9fJ/MiKE6r8n/z2BvI7UC5L81devDZ0uEDqFbdBWG8MY0HGNZ8wrSc60Md
	 cBf1z5VC/cb62pP+WU73JNDqm0bLEEWbQAZojShfqwgrsU3tZbzlWiHrjgTXFmFUl1Qz9
	 BzXCNIoWoHCz+94hZ7fpdoe/nn1AEsN5O//0X3KXZ0sVAA4LNUwm5+Ehqqyr3HA3viw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="NFoxwhF/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m8jCwe6m;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37728606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37728606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NFoxwhF/;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m8jCwe6m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797615770;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=NFoxwhF/WXeySUb1adrebn6Nkfwik+ea3pr01/3DYVg3eeyqYsQ9p28ql4ZXfeVBhE4Tkv
	1mpMS4xBdYD5viiy3toQV2zA+971OmyxVkeO/6RQ97bWX0+RNHrmGLH+XAsw9mm8H2Dx48
	enB/gaEkt/v32VQtHp/wnB7ti4aS0Es=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-81-DiRHrlNoPK2Dm9P0pA6yBQ-1; Fri, 18 Dec 2026 17:42:48 +0000
X-MC-Unique: DiRHrlNoPK2Dm9P0pA6yBQ-1
X-Mimecast-MFC-AGG-ID: DiRHrlNoPK2Dm9P0pA6yBQ_1797615767
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c554240d84dso204445966b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797615767; x=1798220567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=m8jCwe6mSNBQ648y1FPG19hOebVV4IECcX0vhMxx98aQCMSRbtJ4vuuBcgD47TZ2rD
         5ZqZpkLezRYYWXA0AWKyQXEnTLnjxnRowjBuZlBXT6XMXAIWjySHX3MWEHjodxjWHU1o
         OqKbB8HBpWHiTipeWoP3ytMN+uuqCEBaySgw4fs0nvJeY73Xs4a0BKQCOUgC9lpf3sMo
         7NCRCBtm0pQ4Er+MRn2+Q3CgTRZrvEBbOOOb3aZa9lwNUbZ3o5S33aYbMCegFvO/I6d2
         mClW9z50CLkc3mMAQXKsK2PEbGQ3/1zkYT2O9/O+Lim4G/2uZ+r3HDHszHO9hYEaHT4X
         ZZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615767; x=1798220567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=IfCpsm8eN4cql/PxV6Vl/X5hWJRku16V/5fsXI53NUwV71onELyesa6Hn8KiiRk+sC
         B0+QJyNfrlmafrPNidEMbgnubKtZaAFjkDG2hTjyd/dpKRfXwcxK73h2L2YAsuHYCq67
         H3+mWQ2kV9E5sAf7e4asMUVNuwR5rL8U/ptl1TIXTC+ZjrlSjJgnpYlfD5GVOb73xnV7
         5DaEm8pPb2pHoMZALymiqhFWQdfbRpjU43317TrSBVpHv9X3+VsQZEjV5ZgZP3ZEYetO
         HNhnAny9UbR116E3jbaAX/gQK484SoxnqFjHlXzNidM5CegE6kaswKB3soicEhd2WDIm
         7dHQ==
X-Forwarded-Encrypted: i=1; AL+hErHc7JYZsKXCLojzUqiwWCcQqKQDvPgyNmNeWEpttQnrauBElrhecVBWHsXcW12Cs7zVcyYxmpiGnQWcuGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAQgU7JIIQ3ql7lV2+hJtSOj6CdwjHExQFmRakj+OZhxBi9QIq
	jm/i+WwEi0Xun4GGIgVfn/bD5On9g65OBbTCHbL8lSy7CL/8yGs2hlRLufDiEwcx4UsBbCXN3tP
	4lYJkyVhH9dH7c03P1zONB4PUprd8Jktlr72sIlEG2xEmbVqx5jC+OvcAxhosjw8HaA==
X-Gm-Gg: AZFdTZf7vg2NYAOn5Si/EVNUS8K7gxLWb8V4/PYMMfLQ3C0cmzjt5narDLmlTo8RKWq
	JdrHrqEvnnPHGsjiduALysdMJSACrEBPHpMXgcTPKzcmjLgYpsSV56O0WJk4cGxI95UxPkGVmvv
	zYJiF4Co+BxifskoEfexmluYKgBFjaqJdaGdIuamqEWOo+C6Gnsn9bxEEyRzFPGtBSEkX956bWd
	oq/bRQR5ORICQYUZj7RcZgjZheCszQGG5GxrFHTmp5fWQmqxzthxKuXhMItHAiCeRjMtqV0td/Y
	6BbMSmjnyE2EThXDPdsMIK/e7xOS7zKkK+LscdEpj5QU3o2uhN/iMFFM+l4tlx9MqkcYSLOtVZ4
	FSOEZ91p8d/IioBLj4fIIDAs2LB5MmVI/CuD0Ml7w0LYfDt0E2RZ+6EADHFN9SjXb80KqfW3Nky
	gfUy7Vl6iwYcXNgUOBuYI9OtKNUUwKUGHCEjt6gXj6k0YGYv27NgKoPRGqKhoajMJodRpGelqZ9
	Sr0rQ3SD98YdF/M4LWBz+vgrbsUtwgq+byCpxUr/RVEXGtR7BkEWvT42OzUm4Q=
X-Received: by 2002:a17:907:d27:b0:c52:6fa0:5f1d with SMTP id a640c23a62f3a-c56a3782577mr465340266b.35.1797615767335;
        Fri, 18 Dec 2026 09:42:47 -0800 (PST)
X-Received: by 2002:a17:907:d27:b0:c52:6fa0:5f1d with SMTP id a640c23a62f3a-c56a3782577mr465338966b.35.1797615766968;
        Fri, 18 Dec 2026 09:42:46 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm149257666b.58.2026.12.18.09.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:42:45 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	netfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: continue a retried netfs read from where it stopped
Date: Fri, 18 Dec 2026 17:42:44 +0000
Message-Id: <20261218174244.4044342-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214-ceph-netfs-retry-transferred-v1-1-d254a4a71bbc@clyso.com>
References: <20261214-ceph-netfs-retry-transferred-v1-1-d254a4a71bbc@clyso.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
