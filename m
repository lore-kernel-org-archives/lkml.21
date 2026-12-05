Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435228;
	b=KhX7tUacQY9I3FDIqkwyhrURH6/zBPpZAx2IAk3d6Sj+h5YaaA34Eqhqpk6Wp6+nyIKZ
	 L9FLjEsK3tx1fF/DJmUcydiaCubOzu8tXPApFBdKMsSq9g+l+LzhZWTpy7y15FR/n71Hp
	 yw5fOSVSyiWAe/mFPmnzDmUxb4IoaXay3mlU2wHE+i5JQ1v+3iCZWFKcibwQl/IDAYADc
	 TIL7MgKTf1kC7drSFdgquVYYgar1JIag0ww1RyJTeF/AE8FoCK2LFj/Ktcbh4NRCDMwb3
	 ZCd9IabE4lp5PZnAwMXnrPXRk7JvMXU4oip/Kip1Motm9Aqb1z7HvQecPZg+bMkEqiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435228;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=BW3nWfcTm8FPV4irr28EkXidm6mz0R9X5FVZ/5vRyCs=;
	b=l4Psg47idcdlZuDR3eqY8acTb6YneU9MozbScCwU6fqYcAYEpunvW0dLDCJwWb+UKk4y
	 Lt4aQnCwnwQvWN8fBBEzLhlED07wn6MXJP8DHLSANqcNeoAOs3pPbyp0djdaPJJ+vd/nM
	 /vtuuLVwrjM3mo36ih55tWqms/TZWv24+nhZCIQ6SQFRqw7TJr9rTv+XCKicMejdlLM90
	 p8GjnBcoRJfPTtW0QijxOjJZ1QzMiigjHf3L3UKVRcGeWZL3qBP7EW1bXSf9j9bBWtnt7
	 yM4c28ESAmeqD8FZFCnAdFw9ZVQJD/H3yr9B/0rV/e045oz8x54oR+VwJ9C0bi4ArhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="T/O7BQqz";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=qWBqjsfg;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFE1606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAFE1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=T/O7BQqz;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=qWBqjsfg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435219;
	bh=BW3nWfcTm8FPV4irr28EkXidm6mz0R9X5FVZ/5vRyCs=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=T/O7BQqzzYoSyNGKvAG3NbU1zEPMLoyY3seCaA/Kot0b50cDQvbZ2H1notLL+BSNW
	 F7naP770ibdns65LIcTZ3Xp2Dcqh86fUAHZsS9wwFXwybYA52AeEPvOlA7pjlh4AVc
	 2IUEqD7IspColW7fN8Z6BDlkyBUKYwT5+gqA/8jngoq8iISn1mS+PjDgZI6RwbDGvY
	 jKUQAMtQFv+9oFJalS+TWg1VMdxnvhiwOs7XyIvtxIBsj/14pHNRhNj+U07YL8zFzL
	 AhHiLMh49qJjmwyhvPr19O/N0sCCbq3JvmJfoEAzYQ3pbJVhmv47Ol81du09OpsgOC
	 yTKyPehGwzHOA==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id 931AwhKhSRmdXm7BROXOyQ
  for <linux-kernel@vger.kernel.org>;
  Sat, 05 Dec 2026 01:46:59 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435219; bh=BW3nWfcTm8FPV4irr28EkXidm6mz0R9X5FVZ/5vRyCs=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=qWBqjsfgsPZrsW+MzzZxucNj2C3psT/OJdAaX42A3M0XX7mpnOPLoVbokc5FRA6FT
	 w4v/cTfpyOZeAt8BimnCfx/6zjqAlG7P5l1EldLAOBX5DxJWT4qId3Ge5thAxb3n50
	 cp5scoUsoyQLh/8ArUvYsCdk8LcbOuBbWxv/tfapqHlTsHskdZpi9EskW3Ud7v0OWi
	 NJz9P8QWlh2p1U3E1OwIJdNgwK9bGgiBRr5+Zqp4LVWZEsqRc/Yfo6kSUBaPLK6bt5
	 ElnaHPq7IBxAXvdJK6MwLg9A6BWZ9lV7ZvBrNDGbNUXtIhlHU70w7BVgNvOMLh0QT7
	 BJcpvHwVBgCZw==
X-Session-ID: xQcDesKLT0KTvjSF1bzzLQ
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 10:46:59 +0900
X-Works-Smtp-Source: sdKmFAMlFqJZ+HmlKx2Z+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id xQcDesKLT0KTvjSF1bzzLQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:46:59 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Yangtao Li <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] hfs: clamp catalog key name lengths during comparison
In-Reply-To: <3e4cc0d3b1a8bf9288fc1ec8218ac67ce69c1f64.camel@dubeyko.com>
References: <179636379461.1106205.15423253231491526241@skku.edu>
 <3e4cc0d3b1a8bf9288fc1ec8218ac67ce69c1f64.camel@dubeyko.com>
Message-ID: <179643157798.1720718.7241695804078445905@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 02:34:42PM -0800, Viacheslav Dubeyko wrote:
> Could you please confirm that the reproducer doesn't trigger the KASAN
> report anymore with v2 applied?
>
> Also, I think the KASAN trace from v1 is worth keeping in the commit
> message, because it helps people searching for the same crash to find
> the fix.

I ran the exact v1 reproducer three times on the v2 KASAN kernel. All three
runs completed without a KASAN report. The valid multi-leaf catalog test also
completed normally.

I will keep the KASAN trace in the v3 commit message, add Cc: stable, and add
a ratelimited corruption message when an embedded name length exceeds
HFS_NAMELEN so a damaged catalog does not fail silently during comparison.
