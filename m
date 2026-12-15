Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332399;
	b=ZHnOyL9fHncvmsLyySILaF33A28y4gjpXA/dlCGOn6D0csAAZ+iFcGCfIdc6tS/HIiZN
	 BIm8rPRAaZLzA+84egIfG5hyjixLhK5AF1SeDyIC1PppMFuBNb0KY/ybUisppOE2yTdDW
	 AZun+J2XxjhtSXCLgPdk+YAHlGhyNAsAoRVu07eCoF4tRUJF4PkKlQeP+I3WPC7ksp0xP
	 RC9L0pQXTZvUyyr1LHjFUOWhhY9rOX8Q/+oVQsQU+fDmfhzM9Md7T9ftqT/Vb0tIbUmKr
	 vPsuw5lWAj6ofKBtCh30nzkttn0erh4b4K8hLX71VMWKDUjroAbeePVjINUXbQoOv0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332399;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ryHxAporrOjvcfNmsbZkQeVGCu5ZUSx0j692ONZMPnU=;
	b=mRp2E09V7egvhL1nKBEs9MDv2snS5UmIPmqgTyutCnbcKoe8AuVVmA4PoguUwRtCWoUG
	 B3TcEdSNtnBYcQlv0loh4H9L6duRklXELkyllKfG1yoDYpdHFwXWjUheVuLRPOQnZxA2A
	 tr2lDDUJjhvk0GEBdkJi0ge332Skv+76Wpli/K+fRd2m6MhoSxo0DMnyfx8pl+jARr5/k
	 /3ZzGJRRKKNps8b5L8P+caJI23+44QOzpYqGjM4GErIp5HV3iLXUJs4N31IbqCcxiOOoK
	 ShK0b6fxKoFqw0PszT54dBYmcO4z2Mtzr1y8cPJE7IX33Hka/Z2kA5ksbBAndcB5kpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hye+Mp3B;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SxdoNQMY;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02277606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02277606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hye+Mp3B;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SxdoNQMY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797332397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ryHxAporrOjvcfNmsbZkQeVGCu5ZUSx0j692ONZMPnU=;
	b=hye+Mp3BUdzfx9s3a3NQrNxYJwi2DylhBBhL8QfUcnEsIeySh+D5EDorrD5Xj79BH/I1bA
	7khV14Kao3Kkf5Dd4D38YF8fMelxD7pmscD3ibjuux5vtnQfekh01bTiHfnan/Oj1kFAYc
	YBVv0uTXy+HBYDcaRJxBDKGdwzQqB2A=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-313-kptckStmNfaBUGON5vtgkQ-1; Tue, 15 Dec 2026 10:59:56 +0000
X-MC-Unique: kptckStmNfaBUGON5vtgkQ-1
X-Mimecast-MFC-AGG-ID: kptckStmNfaBUGON5vtgkQ_1797332395
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e4e1376c6fso437909f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797332395; x=1797937195; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ryHxAporrOjvcfNmsbZkQeVGCu5ZUSx0j692ONZMPnU=;
        b=SxdoNQMY8/sNzbZ+OHHE36uT0Cm9uEp1hMnr4C6L9iyCxC3I9byM6EQWhOy8NhgRuX
         I/GMirsKuBw+/RJR+z7gZttojf+n3VPrnR+wE2ovxIcUBAo540Gq6QyC7uqGyD0Ue2/y
         HVVoaiC1NDBgLHFiJoP8L/NURQ+n7oUht0YmcVVhPr6gyQwKtNYRbDM95pAa5U9od20r
         4WI/j4IgX93PfaYB+Ztm1WrXZMQs8jC/h7Y48JYLmLXr9Dh0N5tf7N23VjUyUgKvflzc
         aVGPf3sxOkTaPNjtB5mz6p1C136CpZxKvrJa3ETZqrJC7lydlqykrQkzaap6bYXM3KqQ
         s7NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332395; x=1797937195;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ryHxAporrOjvcfNmsbZkQeVGCu5ZUSx0j692ONZMPnU=;
        b=Qvkih1cim+S2AeHgpsR4nljp8KRLdgsZxmps4X7RnR9SFAo9ueUB+3TzS8qTqb8DoS
         U7yrnqS7C7AqPOXep7e7iruq4d3/ZyR0Is7EQ0terJ5okW7eeJs/GlprWulDwoXwXnkW
         hVZSBsdjK9FbpRM5xInIJEQyyW/dBL5ANUKW2kJ39snCWO77clJm9ZELPcXimw0C0zly
         /hD/8mkVf46DVCSfWiJzxBcU0L0vEd8mz7UZWBPOv8OUvZ51u5uI8oEEKxUeAjCDbyom
         eFU20tWVqvyGlEiCpwbe3Teii5qO2Ob9KNyVOo3wuEZQtajW2LMuHSxZoIKTwbQKhpiR
         EeGQ==
X-Forwarded-Encrypted: i=1; AL+hErGUdQOlFpvQ7QnG6LgsR+EkIU5futG6SA12r1zcxNRIdEGj74merUrl7y/JCstY0SUA9WkHoyuvbXFcBlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzg5Oj91T0lkRjPGKpIUPjULiebuu3VwLUHIGML8WeqI34K4ai
	EXH/rIR9/6J+5VJ0LblbSp3jlY+RoDXYo6vIvic6cRDNR3/kEdADOW/IyZZBMaNjX5hgwNmpM7Q
	SDrPYQdtKnHCk16iy4Vv5Jdg0i2IY3UXWYWYPhRmU5I8Z3g1DhDF38TWhjxQ5Ah9htNLUbCr7EQ
	==
X-Gm-Gg: AZFdTZf/s6Kss6gCTfParL1MwlR/+gjL9uVA6fQ1HqjElBOrFKxt1ozy65jRgDvIRM+
	5iGmz4bqwnG+ChKb6vNdgFgvALNz3pgz1A6NB0eSl+Lo3ZOVMqWvkhki7/QxyPLjewrUTpvKF+l
	VvAC1JrXpFhdu9wxyeEoZjFPYYgyxKtlYAN8NqHBek8TXyvFlYaGR2NvMDdj5JzEMw81Tdlga9L
	zn8rbunGAcDS5qWw1EyVQXYXYay2b1AUk7Z9v+18wlu0uPr4fVEYWlxC89+vS5caJYcnLlRHepH
	4EZH/y1/2h2KLU+vU9sIMzK0WR/aG8gsW0TmDNNZ3eYzkPlNGd924tR7GgMlbXjV11Fh5Q2cfIK
	JRe2Sm+f+ZvDopUPI88jn0kKKz7SR/k6pVQmLe79OoA==
X-Received: by 2002:a05:6000:4509:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4e923cee11amr2165805f8f.31.1797332394621;
        Tue, 15 Dec 2026 02:59:54 -0800 (PST)
X-Received: by 2002:a05:6000:4509:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4e923cee11amr2165757f8f.31.1797332394057;
        Tue, 15 Dec 2026 02:59:54 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e967168002sm2681833f8f.14.2026.12.15.02.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:53 -0800 (PST)
Date: Tue, 15 Dec 2026 05:59:50 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Amit Shah <amit@kernel.org>, virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a
 failed restore
Message-ID: <20261215055940-mutt-send-email-mst@kernel.org>
References: <2026121512-guiding-reversing-07cc@gregkh>
 <20261215102303.1039-1-zhaimingbing@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215102303.1039-1-zhaimingbing@cmss.chinamobile.com>

On Tue, Dec 15, 2026 at 06:23:03PM +0800, Mingbing Zhai wrote:
> The splice check was a fast-path bail for the persistent unplugged
> state; the authoritative gate is under port->outvq_lock in
> __send_to_port().  The truncated subject was my send-side bug, sorry.

I don't understand what this means.
