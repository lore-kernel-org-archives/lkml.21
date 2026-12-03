Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321031;
	b=W3TNKybn/M7ewN2xnJd58eNfTcGnNjaXw/C86f2/S0uPiO0Sgt+cSCqLyOAyDEBJ4bWR
	 4XkszBwVBJtqO9TGESOXiK0nro0bbLdfa/MvBs/QrUMJrr3a0NcLOmqsua91FC2J2xtMU
	 qWbr8BH/NpyCu616WdteofkKVewFvDSQGAFcUKWK/GjdflmX9PiwZxBEnPcG9wK/A0pa4
	 mpTmprVO/1RU6WC4b5jFb6nZa9diO5qLBZJ2Gk/99B/b/ZNvMupyCt1dwdXq3opXKBcfc
	 8X3P5f5WK5wXWKzgiAb75UnX5wjGB+nmsDFHkvZKNpKYN3eSjyyCNL6Gw0mk1XzFVvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GtBq0QKWnat71pdCw9+eFqUKKW16tJl3/JKfz5B//L8=;
	b=rcWvOZfcsORUTLk/AoFwFVz2DQplA54U/91Kc1qbA2dzILP3/knj8xEB+ARBw2PS6MBx
	 YAtshNvpXCo9naTuW4j5Y+TFu8byT9rKQq+NtIRZqgG+iuxZJO+n6LI33ayTvJiXbP/5x
	 E3sgp9VCbzz1lGohGGoR/ot1J5ho7KIW81eE5vo7gH5Di1fJgD9M+x8GSpk49YUuxft4d
	 Jwm7IxVazphSiEHVM4dS/2pQgxE6T0r/DowOSFpqd+eTukIRRdCg/SH8osVpKbS8AWnA+
	 6zneWEP6ltAgF49JmJzGR8NzhYbecrxJpNld3nVFQZDTBZYiJAesKbeP3Vlt1Vbn09Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=jncfQEkZ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F40606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F40606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=jncfQEkZ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b59dfe466bso87947c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796321029; x=1796925829; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GtBq0QKWnat71pdCw9+eFqUKKW16tJl3/JKfz5B//L8=;
        b=jncfQEkZ3HGrPN7nCDmBnc9wC4D4r3VpxjmqGLdG5Wm71EcdKfgaFzpSsvqaDYGwMm
         UApfxeWUMJXOop2TImkzv+ei5BlSxa8CBvqG3MuFJltdwTTVzoK9BeNF908kZLt4Lv8E
         EhZlyYK20rzFrGxJev2I1H/8fXeS5q+bRXd1mtO6OFMFQaCawuYMBNcHVnjzxPOF+Qso
         fWx5v0/6NY8e58W1SwQ0nz4dJhN+mic2ojUuO6t4xuV7ObtDBZjb98AFGkJnH864BoJi
         JiyY9P9q8vk7j+330Imv1HMWsvN/RTwgOLzsYETnsnjxwLH+Cb7jVNVIL9VNBODb6oHn
         jrtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321029; x=1796925829;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GtBq0QKWnat71pdCw9+eFqUKKW16tJl3/JKfz5B//L8=;
        b=kiIK8c1ZVZ/QVfpS8xzRuUqjVIeYZa2/S1YU+Ep5L7p2RbhUEcg5icUAS4JZAdLUND
         2qbTyBYTBLuF05wzfWKMWY9ZlysJd/cdUHaXZKyNHXtW+DQmUHXTU8pRp7oJRQZqpfpy
         KTijypmenXm6oBHVcmbDSKf3+hvLFWScEqfAXgXjKsf3o4j2zMqdyxsMVxW8+llvKVv9
         0CyLkDd883dq6Dd/kzUnW8lb5MhvB+AY0hWEuTeMDECCwwfjFoiKibvzaT9cEfRr5lsq
         zqUI8uUuYvXmwbuCg7Qr4EsWBXfRUbdUOiRs5V5UnDhxj6tOggqN5NW+1ewx58Hec+MF
         EaaA==
X-Forwarded-Encrypted: i=1; AL+hErHDTqwYFsUv6r1Jr3ngiPLqX8Bxp15qINKemVOCLZ332hlsSx+AXODhHuM0QAdmoG2EG98YMEiPjpShSwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+c4Un0wMlsq8WM4TCFR6Tu1pucsolROH1cGM9SE+TE1YjtPBKN
	3s92ouxLTWJry3tEsaTJleDawI8+f1BlL4pTOVlLV+XhYZBDL4bVsldWlmjkySrTBgs=
X-Gm-Gg: AZFdTZf+Lz0wFDdCRU6YO4KE0ZUNsmCzXHDep4sod/U7yBfJB0RNYTQhipMN7nLVOCi
	E0icygSLnXOcBr+SNnJM4BcllX/r3R4xc4oxU42HN6yvA9CEknaOee/AYz/fqBa7QgQsJNACKm/
	UXIhzSpQ+y5LjECCFsrGi5xklO5eT6qMjT5sAj3HobJKzn+g/xskrqECkJPgAOHHZMFIXcZfY+U
	Fsx31j7ehvZDKeAZDBo00KeIV1O58XJ8u7e49bLET4b/RKVsY7cG8ozsBhmAyE2F4XlzSBS3eRH
	NGB9ivrAKyhDzB7EP1c3UkvXQUQpanSGNwx/svCn6ECdVlyFnHkCw8OVIvGnW7+P5LYUdZKawP+
	jvWHsBE22YQxRAJa8xuHmE9hXXwJX3vs5va1fylrfbM1jaD3JwYEHRnXMsktZ2zr8s98+WgvvZk
	Trpx2wXGiIpdi3IfzFxLl/YzaynxwwKyDtFiGLOmsVCsUrN7X07EOxiGMfmBNZYIs/GruVOirau
	eui0p3DmbeWT7NiJ8E/zuh6ZaTTVZzdcY2Y6q6/5tWbqGtw0AKU442tTcxww4ql
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr56026407eec.35.1796321029540;
        Thu, 03 Dec 2026 10:03:49 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3874d3d20ccsm2044961eec.2.2026.12.03.10.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:03:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZB9n-000000072TX-3T0Q;
	Thu, 03 Dec 2026 14:03:47 -0400
Date: Thu, 3 Dec 2026 14:03:47 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <20261203180347.GG1074888@ziepe.ca>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
 <20261203154132.GC1074888@ziepe.ca>
 <axGeN1E1N0IpthrK@e129823.arm.com>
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
In-Reply-To: <axGeN1E1N0IpthrK@e129823.arm.com>

On Thu, Dec 03, 2026 at 04:52:07PM +0000, Yeoreum Yun wrote:
> On Thu, Dec 03, 2026 at 11:41:32AM -0400, Jason Gunthorpe wrote:
> > On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:
> > > 
> > > > This RFC patch series introduces the arm_firme, which provides
> > > > the common APIs used to firme service driver implementation.
> > > > each firme service driver would be implmented based on the smccc-bus
> > > > with common APIs and add firme attestation provider with smccc driver.
> > > 
> > > Hi Yeoreum,
> > > 
> > > For an RFC I like to see something that tells me why you don't consider
> > > it ready to merge.  Is it spec isn't finalized, or your have questions?
> > 
> > I though the spec was still alpha? I know we are still having
> > conversations about what should be written in it..
> 
> Yes spec is still 1.0 alpha 4, But I think it wouldn't prevent this
> series from being merged?

Given ARM doesn't put any decent way to negotiate ABIs, it cannot be
merged until ARM commits that the ABI is stable.

Even beta without that commitment is not enough to merge it.

Jason
