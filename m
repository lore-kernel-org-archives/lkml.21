Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102616;
	b=aillh5G9pyDmruyc8HVE7+S6wfK/gxeyEmL82Q/pluqDL83X6p9ml1lmmzerQm3KVuhc
	 SkTX+23Gg32iUEX80TkQb1yGGPsUCsLJIvEH2sVoojRPwGMXM6lfymUye/lCih+Rbgepz
	 l411NKMA14bjN+h4n8aRqWFpJs6HM/OQSyjK8JjWfFjSjDXpT2bXAcuuxm4EokEa14Wj/
	 FQr5nCkCZweoXM3JuWiYDNuKWZFM7Sp2ySBXH0NFsibH0uhyT9hQpaMO1OSq9BMqksdXJ
	 jfPkd4lmyPQAqmmYt6m0peA2wrr24fR+cJEWEJ7Ll/caKTEODS5UD2P1WQlOZ6raAJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KcmMC39xJrKoOBXbRKI8mkbf8VxPhloVPs8N35yF17w=;
	b=FRty+wE2rP+vNeUWkTuSaPsymfYOfdid0RrftDK6uY9an8Km4jVATMWZvbgF5u1MMHZZ
	 vfygyhAGyW+zknF3zo1HTi+UNEOWENIqhyE3eK86BlGcZq/wqgMN+fN7FXQ15j4s66Xmz
	 JUCgp4L5VWr4ExDheU1yXghK8Qnuat+vqpg7c+8mvOmAPMcIJN7bzG50yzvfy+onDFGJE
	 tcftfhUJKs+ZF7z2K4sYKI8Ph6mqW34mGbxpnZd8uzFolUOOMfc2up7tWgxUEPiykVUgQ
	 bOQz5RgYttD2uugWGWe+yTv6RGmBsfSnXWpOTcihbNHuWbetTJ45PQlfgcYvUjc/4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxJGXRFf;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46215606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46215606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxJGXRFf
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so10136769f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102615; x=1796707415; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KcmMC39xJrKoOBXbRKI8mkbf8VxPhloVPs8N35yF17w=;
        b=oxJGXRFfs/Xp2/VJc2Rq1wGHGWwol1RkxopyrSyKMOwT6yHOaeysnMwiUcEcz1CifG
         4BzH21I38aFLyQ9WS29TUasgu07b//V8iNXtqZRitqtZ2AbeD6kF388GE4yz0hNgfWPp
         Z9+nStLNPOsA4r7ohdvdUutjtjeecbcVHeQQS14nUgudbHd8E37qNXQke4xBCqb0MOEF
         J2LsANgZOpaM1IZot60ebgrJBybFT1UXqsilPXtb5dxaRXe8bdy0bfN2LehYWlwQQbsH
         c0Vy1/MMoxKFT0jTd1sJEMv029krLl0O1+TWxDc2BThrxyoDPqCPR4n9nKpDlHjRqhNw
         1gFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102615; x=1796707415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcmMC39xJrKoOBXbRKI8mkbf8VxPhloVPs8N35yF17w=;
        b=UNkEmzATAgPzEGvtlT18EYFajyzAfJ0t5XTqATT1dow3OBGi8qId7JG/6ODP4wWRcE
         8mlelh7/2/L8jlE5PmneOF7Qrt2cvyUlL7Po5I5UcvUCjXIhHVqVz8kPVyt+kJR+qU4J
         Tu0AEaXyaGHYC8pYJqF+3pYxRVMzyKe5HeQf/gyEnXLXOgmHlZsBE32Elr2WZ68jQwU1
         RiE7Y7kpJVc1Tb2GRxeqpET9M+I14tr17D82MTkvIsevsuxJvuHXuexw79jR+pObakSx
         7d3iDD+ONFh6ifE6RIiQouMVIi/mBu2d7Wv8l5JSJV5MOcXOrlnefPzB6OWK1MWryOtv
         4jZQ==
X-Forwarded-Encrypted: i=1; AL+hErGLKriEFechkY7+HJGFKhmdPW47Eh5B3mJksZwdtEp1DwN/CY7Oj9erKxGnnrF8QcE0dH1aJxRV4GPbeSM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hkzPypVN1cz0NWqZpfdDcMUOn/N/T2SIIz0/5x2v8AQ7cRdLv
	cUBCa7eMADYMjr4aNvgtTIGk3NevOjB1VfLN+5b5Vf8oK/MY7niiLOS6
X-Gm-Gg: AZFdTZdTQcUF5/qH2E03j4K6mkG8+9/s0WMLX2kqpRokQnt4XbG64H17xlc6sHaCeJa
	QZR8zq6LrwppE0qKpH+BHeQpe3o7ckfOJfJDCpV5jWwvbc3gS3JIefMIIfGMMlgpV0ezVGy8X1j
	Qgqru2OTmUVEgIl1iCFDOftJ+vfL9uenxXhIYvw5Ra/PyHuqx+XQlcUSL+3RakX7dlIjo1ni2vS
	TMZVaJnOd8jtEovsPhodI01M7gx0o0qI9nkhK1TjFifPMHutjn7Vesm5hpt7/U/PfILjcSH40Yk
	p8W0DxnGYaSQaoWWlJOyIMFknxFyIOpJl7l2B0CbQCw4TNerHk2UmVCkqMAc8F/qb6uOWJoCrIX
	oPiBcuDu1rBCBc01RciavryJKhjMblYnTd1B/YLICH02I1ddpewisq+4OYUyCFFZjq0O92nmOkt
	KHGCgXZzH7C9OK1ZNk0/WE7uxFZ8SJ1TV2J0SvARpWvc6xxADEkVyEwZsvdnmO+gO2ClJN9Ts/o
	oPyzWVjTKl3+qgNCYhkyzOPRLaNbJ15xxHzZGKsg44i5TrAGtWp5iLdlZCg6IUYux6jHWx8wqL+
	5dinqqMhMxj+bn5yvQGsDFSj2mmhc6fa3PnP9jSxKEKNeqIrzQdxd+wHe8zkrAWoGOeMUS5X0tE
	71eAZfPs57bFh6iw1PF2UUDbprOX5r9cMX37Zpy0B0QVCsmcLliAck7hlr/CzazFyuA==
X-Received: by 2002:a05:6000:2997:20b0:4aa:d196:f325 with SMTP id ffacd0b85a97d-4abb7f2ee9dmr48837862f8f.40.1796102614591;
        Mon, 30 Nov 2026 21:23:34 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf62f7sm68464684f8f.13.2026.11.30.21.23.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:23:34 -0800 (PST)
Date: Tue, 1 Dec 2026 08:23:30 +0300
From: Dan Carpenter <error27@gmail.com>
To: Gleb Titov <dexield.community@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org, ac100@lists.launchpad.net
Subject: Re: [PATCH] staging: nvec: use dev_err_probe() for reset control
 error
Message-ID: <aw5Z0iNWYUVV8xCE@stanley.mountain>
References: <20261130193540.1510-1-dexield.community@gmail.com>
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
In-Reply-To: <20261130193540.1510-1-dexield.community@gmail.com>

On Mon, Nov 30, 2026 at 10:35:40PM +0300, Gleb Titov wrote:
> Signed-off-by: Gleb Titov <dexield.community@gmail.com>

Run your patches through checkpatch.  The commit message should
explain why a commit is required.

regards,
dan carpenter

