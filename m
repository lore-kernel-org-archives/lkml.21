Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826810;
	b=46T5MQBWq1RkO+6e4IpneiW13PRxdGfqcbQWnxufg1DhUs3t2l1IXe7nVE1BnOkxHRwZ
	 01pCTZLezxUi+sd4m7jsQ+PV2hAn60vLSb+nAi+f5YnKFq9FBYiERO/8kFEVDnnkfAzPu
	 FfxrJPuk3A7Si2qbOywg4BekH0Bl3dfjHnKCXHWPJsuH08DGGoNwlp572WSqwuYDqzvm7
	 0go+nh0zy/qXOnHUdBviOBxbpYJV+WRYla5gKPO3o5bkWcaCmzLUIxig/g2FMkbqojSx6
	 fNaLRWDxdGjenQeO9qp7elVugX4JotzHx2LHZXB04LiH/vSHNMPtoIDGsWaRUKi3zJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826810;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=WiDGhemJPzD5i0MaPRS+QGlYFdCEHsJ8odc1NnDlpIpG+ub/UIKeVROIVGu/xXTgl9Nq
	 gXFyn58FBo0f28rGhzzaUIXInmSMsFqPNLmDn6iwrsMLFQRAjeP6wLIfVXBj4vtXm5o+p
	 b/C0AEjraCVkxvO5wzFQu/osuxowVK2Hxtv59HBWZ2lN4q+3z0hpM4CFm28JpSIrMzYvG
	 3IPcmin32KsSl5SaEu3stgEIoSFHn7Zoh9aEkq3KPNjmtY7lF4ghroPUYiHQMK8CU8L4x
	 BzojHXSUixj88vdiVaTVbteQMzSlahC92fil46oxvS19K7z9wni5glSPhZFtOUTuEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="aD/hKIjH";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ItHfgizj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB48E606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB48E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aD/hKIjH;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ItHfgizj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796826810;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=aD/hKIjHXdW3/oQ//mwKoRYUy7sFch1U51b/C6DS89k2gXUeTMG3HyxyIMra6AhiR/ftEP
	7ZzrUYdfjdpmV+8Y8l6EEiOtyzL1rMm7HrldHxcowg1z7WNt9bUtYOqXre75sB4/EluPGJ
	wrzUOL/nAFk9NZoc4FoW9j3GsZo/atk=
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-609-WCn0nGO7O0S1NQyC4jU3lg-1; Wed, 9 Dec 2026 14:33:25 +0000
X-MC-Unique: WCn0nGO7O0S1NQyC4jU3lg-1
X-Mimecast-MFC-AGG-ID: WCn0nGO7O0S1NQyC4jU3lg_1796826804
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6bc4889feefso542418a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796826804; x=1797431604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=ItHfgizjUgjG1QLsy6GZmFMFvyuNikO1MCpLGJjS+My6L3mWoPIHkkthYfNBSnMIx6
         fXuCItXlAv4KwUNfe96nhLFH5dy2zTYmtKdb1pqND3K9U2ocj8AIq1wyU2/qdEwfpaFZ
         r3NCG1t4yspn+o/xVSMfu6eznBWo645B5cFK2qXrwCJ5PLt4bpyArEYoP3qpGor8vQJ3
         5zdulvKS6JUh6QmebbFxJskOA4ox5HEHxVU0C5x/hVT28mgIxcYRHlGzlJKFhLjw8QXz
         mgmrXnKQP5xwF8aTvWwwvyYFYIZywXfy4s8cU7vePtJqP4WvLek2KE2hd8UeSQpjDFEu
         E9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826804; x=1797431604;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=Qbcb/mfsU98SGO1dZd7WTiz3agu2NamFrt5Nb40LOP+/MMjwafZ2LIOjFsUGP9pfSX
         UzgLYIQk9iLmHEjMVB+v53rvPqpU2ptWr15TeOigy0tJQIbrYmPLhywj8CzoMV4lA9/a
         2zOfkymOW/lLFGvQIxeY2L25fA12rW1QANLKExyij1CKm0WPxrz4Qp1XhNginI0hJyIS
         avwgmflDqURurssQmmtJidASOTLFVAdM4cETlF0vFy81/GfM66DSZxFl06QkY+OR7eYI
         neFJSgnMQXQgAPeIxSp59cwOWBYn3W+ptGEGnn1xGFR/bPFFG/uGGzrXFAvVg5hfYg2a
         HKuQ==
X-Forwarded-Encrypted: i=1; AL+hErFSBb4e4GUEQRsVoPVlM0EBZsfMXirXofyvkDohVTKaObf1UI7AZ6ULNK02Tw2xS4/qaKA+5MVE9xoR2RY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGftU1NTb4DWIVnY8EWVEutPkAeyA7uirGagdEhlfJ1fKy671Fb
	5JgieUKTkfcq+1kvOMMK+belF4aK1QjxSHL67Q8qublP57DN1lK5W0hbaJELirU5r6IGgJnac2r
	illDhMQKAl1T7GPK1bkwOrBa2dRBN7xecZdVLtSXMLYGnEYl+v2roG2mCDKDBxM3kVj47ek+DzQ
	==
X-Gm-Gg: AZFdTZez06jbGtmRO8Ye/8D90oCNZldEbgdXj6xx49XgdE0hCyPSn9GMVGhU7aCfd2Y
	oNZoMm6VM0wV7WH8olxZMUpO8XBTWps+yTs9Wn9GVM4je7mvgBIbgEb7ax7CJp0TosrXk+dOzT9
	VQk/eek/+4JwCmm5RVk5gKbRE2HNsQ0YJqO6ESDIdd6DtwwCpI9PnJkrdtHC3Bu4SSVZqG9iCsU
	pO5gb2oXIZk4oGsXH3TX6zxUeU27v98Y2Fb2hIE9ar5dinkZrTgmTwQ9SExIMUtXGRPpF/RlHg1
	QVKDQWwQIX1BXzJrmW91WuM4XWX9dS4Wat+UqN9s3MGAz/1uGc6shXEk/wQ0a3dZ2tdE3ufBDXj
	OiChPJ4Yj7l7x7W4/B/+NKOv5gVj9y5yLZOD6aZuom7wLiRqezD++Tb9imqDVAbaDiZAJidfnfd
	uDBRMyPxcH0y/PRNz9rq/5yn8EUeTkhkUaaRRAosv2Uy1G0S84d7hxK8irOE/iHEi9lCDa4NWHu
	qhQawN3OUbJ7xUEiwJkKq/K4JXGfO09MHs+iBAgYgl/m0VpJLB9
X-Received: by 2002:a05:6402:e86:b0:6ba:eb4c:aa6f with SMTP id 4fb4d7f45d1cf-6be65e1a6c1mr1888223a12.10.1796826804509;
        Wed, 09 Dec 2026 06:33:24 -0800 (PST)
X-Received: by 2002:a05:6402:e86:b0:6ba:eb4c:aa6f with SMTP id 4fb4d7f45d1cf-6be65e1a6c1mr1888205a12.10.1796826804166;
        Wed, 09 Dec 2026 06:33:24 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660728sm810774a12.25.2026.12.09.06.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:33:23 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Yiming Zhu <zhuyiming@kuaishou.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph: fix NULL ac->ops dereference and hunting state on auth failure
Date: Wed,  9 Dec 2026 14:33:22 +0000
Message-Id: <20261209143322.2712290-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
References: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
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

Acked-by: Alex Markuze <amarkuze@redhat.com>
