Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212829;
	b=koTxnSTFYgay3lQpM0bJ/gEvaA5dJiGIvXmZFzwtakvqUatmmYHwF14j+8MRjpWKfTg3
	 yllcPl4DikB5S63Im5lvfIyvkiYZHSAMrzJLfJd6Zkzt3Xn4zoDl/Yobh9rPJtsQDI51Z
	 iO+ndPcUosd9iHNPKsv046Jkp2txEiPmTgWfQ48vXfaBuKUpJj70tYy1Lw7U240T4xt8T
	 ptxrW5n96MvqoYrl6HkQDiIS46mGUXEZwdzu83n1ATP1DF+klkimvcQPi4K0TnCyE+H0A
	 IT9a6He51pQfBMAehoCONQfSVWhV/Lw/3NRtk+itF1ABk44lD0uCKet7U0G7jI51jLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212829;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LwtRND+r1OIIK55ZcGJJM1uW5NJHpGt1kkcW4kyYRRQ=;
	b=T2/41QbNTowNlV1JrC+e+SaXNqR/z5ECBnLLTGq2X8wr5hR3Rg5YyWNaSm3ZIeAJ7rm2
	 O/3HqT1kpkQPfW7RfQOr4liAuf+jVbXLn7rKzR8CW8JFVp9iwN84d9l+25w7miGiXU6cQ
	 WaLtVzZGriIRDtZGTZJvN22ov1ztqyd/2zAy7RWdy3Mir4OV0fulPWWG7H6SIT9+HfCl+
	 5kOO+kyDB/cJYyw9QXBhwDYb7n9mYIGD2BU7A39VEHEQU28KFGq/2piA/5531e4PveD3w
	 4QSOawE/KxG/CMycoff0iXPEpIJxLC/kXDPlU+UqC2El51yLTfhfFMbaJiS8GnKQhuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ByogIwHl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g7eaqYqs;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530CE606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530CE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ByogIwHl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g7eaqYqs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796212829;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LwtRND+r1OIIK55ZcGJJM1uW5NJHpGt1kkcW4kyYRRQ=;
	b=ByogIwHl4kU+ja+FzTqkopxTk0RSln5Cns6r6gy8v3vBZ/Zp9qej4FYjviR86Og2/PKBVG
	aDQWuEYSo2TrAwfKBBcXhtZ80bVWlMAfgLRbIRuubodtuvoNT678sN7YBBIIxO2ZV+Qeug
	wUU0Xvlsf/5AAAmPA1WPu9a2FkaAVyQ=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-447-gTMv85KMMX-y4tZwus5B2w-1; Wed, 2 Dec 2026 12:00:26 +0000
X-MC-Unique: gTMv85KMMX-y4tZwus5B2w-1
X-Mimecast-MFC-AGG-ID: gTMv85KMMX-y4tZwus5B2w_1796212825
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c4d34d6082fso1028919666b.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796212825; x=1796817625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LwtRND+r1OIIK55ZcGJJM1uW5NJHpGt1kkcW4kyYRRQ=;
        b=g7eaqYqsUlITih0qnvdRUOh1WnZh3BeatVKkPwfQZp+CN+RVGLSBQk5B4JFs7jMofq
         OlMvsYlOcPJR+4AHHD5eClhxqDV7aZsmYq13rrGqzAmHGWDhXALGcPcVQKTiHANyYTKn
         qhQ3OVT4CJZBHvyB0X5CTB2jS3RJHIcJcuy/Cm2LDpWzRm9yClTKyQbDzk/JLTVweOF1
         ez0C0TmkpF9xPjhk9Hc1Wi05KTS5n1cTxIRePL555BFjVCaSscFbv57kCdlSxPNk4yCn
         gF0Gfp2NUloLMRxmX0X2sl3hOSj0Lw/yav8ZYe7vTaQor6llIkgS4VJpjRHrjyQmoheq
         tdsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212825; x=1796817625;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwtRND+r1OIIK55ZcGJJM1uW5NJHpGt1kkcW4kyYRRQ=;
        b=Zjs82O5eUL5fi/LqZ3GZN/m5J7xQe1gIrpWMQ6TYaxYIbS2j/HwbJK4a7r4My4Jimc
         aQvs32yAtxyjJgAhAkcWUU2WQpGnX0qVVoW7kmLvWMQ3DF9VM4LGZ4l7wbkZ3KR5tdkH
         RUK8uzhXxtp+Cy2gVUpUE10fDEKEBrVRHCQkR2MV6kGXkOp2RJAtFPp4UvyQ5bLfTCDh
         JeZH1eKcTCUwLWScXWH4HOiiT8npu+YL/7ewV2zpjG2SL6qTn1fNHRyzCMmGElyeXhSK
         pXqZemNCD5iebUC7c8IarqcnmUV9YBEXODNMcECmxq7bjg1jxjRPOZMkX6W4ufUoaFkG
         tw+A==
X-Forwarded-Encrypted: i=1; AL+hErFg1rD5yceZ4hnYmo4sfOSyt80qsmvMSkOJBVz1/ZtMwYf8meTRwWhwZ7LrPCQjwSMmX6q/bj3vl4WsEIk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NTzq7lrO6Zmx47nPBUX4zRWvNhLrLKLssKx7Fj74f1SEXX5ZI
	4e17XTYQpxLeuEvLZDBLiW6l86Ae+sBWeFqhshJgqGOsXFQIlOukPdDVgoTbV0vdWqxGB1QxxaI
	thOriskci/OHHqVkjhkEnuuIqKrp63D/cdKAuPAlVmj7g9aEY1aFCs51JYbZqnizU5A==
X-Gm-Gg: AZFdTZfNHFwsmekpug/f4QpD1WH/6OKQ4rypexcwmfVHMj18Sb/MVDyKcoyLkJLfBoY
	Y3LXvVTJ3udv/oKpOQFegWXrU0AZ/JvIyaF6pkU+brAfQKton9OHl2RY/QjZYFrHE20OSeEM/rI
	bvBaUGeYqM8tJHJwmE7QUC7BkdK1i66x9/kAPdd/Tr/QPwXJS+UFyplWL6ik8EjGvUrHSO/Meh7
	8NNsCHCeBTLZXOdEl4yYCgNg+/nXEJ5h+aKRn2+7vH8k1cuARn39pO0YHXv0DH8fwpHUQ8TANUa
	HWE2TKQbdIKfCjWdOO4L6BTS0vb7U7zvluRZX0OuLhjKxtNlsmgLBU8cs3hFIV1ifoIM1FN/aB3
	TE4OP+iQimRKdLDPXS69/gKqNG6jQ5fCTUR1sse4NJVvZeDmELVRhO2Irtg6vSZ+e2qiU00N7dQ
	vcdwvqKkMw2Dblpkpi0IzoQWX7t4TftkYiDrX2lXPPKdx4oUBuwEaaSBouF6OCsUUCJVPRDjwhW
	97HAiKyvpNT3iOKiQ9Y606vWET1kMpByeiwfQ0gtCQAswgxdh87
X-Received: by 2002:a17:907:3ccb:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c513a811d6amr3216040266b.18.1796212824943;
        Wed, 02 Dec 2026 04:00:24 -0800 (PST)
X-Received: by 2002:a17:907:3ccb:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c513a811d6amr3216037366b.18.1796212824524;
        Wed, 02 Dec 2026 04:00:24 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae679e3sm1351766266b.22.2026.12.02.04.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:00:23 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: only check the caps of a clean file early after its last close
Date: Wed,  2 Dec 2026 12:00:22 +0000
Message-Id: <20261202120022.538690-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com>
References: <20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com>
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

If data writeback finishes shortly after the last close, the completion
check can run while the recently used write caps are still wanted. The
new guard has already skipped the idle check. A second client opening
before the wanted interval expires can leave the MDS in MIX beyond the
time the old idle check would have run.

In MIX, a non-lazy MAP_SHARED fault can dirty a folio with Fw but without
Fb. A third client can then complete a write to a different part of the
same folio, and the mapped client's later whole-folio writeback can
overwrite that write. This is possible without this patch too; skipping
the idle check can extend the window.

The CephFS POSIX documentation describes a cache-coherency limitation
when a file is mapped on multiple hosts. Does that limitation also cover
this case, with one mapped host and a separate ordinary writer whose
completed, disjoint write can later be overwritten?

Thanks,
Alex
