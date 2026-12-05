Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483263;
	b=Z3GffyZwNvSTwS1q6lIRyopG8CQV/MlmPr2fpFWdULWZDxVmpTx9IFGsllWDBNwKS5au
	 4RnPFJhbYjARFCSghOMBABMJ7m1laKSY1x1gCdv7rrL24ttvHczl9SDXSQACd3l5sWHi2
	 //hURAFxDm/60zMRIX1vn2xt1l8CSLzCaWyDsaHr6Q+iF5jyJ+MpP8gE+6O3pNPjvetvp
	 g/ZxMFgA+WAE4nzXqCQfgCixA/VMaFbFjZOB0gsVVB/AnYPHqVNQp/54esT85ff1i8VAO
	 oaPhVwOjaPIV8XnzfO3JVHYZAhXtDM5fXTc0a3NgJnO48XDMNbP4zJu5TvIJxFOwpMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483263;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=dnVw0LPH3gxClOMedDESVZw5+mAYfcM3l61tyXlSkXY=;
	b=JgS1h6uz5ZR9v/2iuq4pzGebV0EnpVpwug8FiuHwnZLZvHw5tUhCKFJJIaILAyppDrkb
	 tlzb5RzSx0lXX+T/ena78Aj9+hdWYbV9Am0jO4HqGUqFrlOA7psKkTXoMfLolmxG9UKfk
	 yUxlpZLFBYRJLu7Yzu2uultDt9GYNuCp5vtrFJuSrZ8rqp5Yieia0i2Cr6mWVEFJyf0OW
	 E/TTcHwrjYmk0Vi04bN2nOSI3oV6vqrvY6mYMvQEv+aKhCUNSrSVOeeTa6HTJFPI/4s1H
	 3Y+ufL20BZlgEJPZbW24iXK88z9CD9g930aWY31U8TZBjPv9t4jpwvLVW7ZEJyNCbAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b49TGWOQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9983A606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b49TGWOQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35A221F00936
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796483263;
	bh=dnVw0LPH3gxClOMedDESVZw5+mAYfcM3l61tyXlSkXY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=b49TGWOQrDWuev78lSIXQ9cjQQtArN3hywPzQ7Sx7M38HY7uODIGrNufNBiMMuHuO
	 j7vWiTOEc/G4UzgwyylutiZHFNPOncFRMj7OMGBDhhj3EraHPa9wvXsdy4jS7FDqLp
	 4Oeuacl/FEnxsxpeTDjh/hsdX4dViYs915bh9hjRJ8GV2hUPI/Ii5R0agJL74nfJkr
	 pn2nFXVnQPh6XJ8WRoF9PiUwEHiQDOAZxmrnHvYdId0doOaOpzDc/m6G04jweQux0C
	 1emw/yfN8+BSbeQ/bko2etgeRQ3uCe7ejNnHBxmFR90cS/8r/khgx8h72A0snzMEoa
	 14ncecSAcKVeA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id B093B198003A;
	Sat,  5 Dec 2026 10:07:41 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Sat, 05 Dec 2026 10:07:41 -0500
X-ME-Sender: <xms:vCgUayj5v6vhYCvHA4K4JSOHZGacudbS2CcEEKrvnxmqIrJLxTpU_Q>
    <xme:vCgUa93ZBddul-b3pW3vI9c-lpKfaFcUFXrMGixPy5ih9qSSl1-5LKXIIqvvZcUCS
    d27oQy8Q8Mz4H3YB9lB5_GTNIFNMIDCyLfWkf-xi8LeWlMBjJ13Jro>
X-ME-Proxy-Cause: dmFkZTE2V1mo2XHPb9y4AVrSbqJWIUwga5w6PCjlLngbIU2CKVfpclgvyXbnRLfkeC8doq
    QkqAXfad9s88VsHumnOh3c6ptulHBkE1/jF54z9MD5tb575Hcg/zi3Z1hECF+2pkSOEHpM
    m8u5ARs8NFWCD1XTNSmAGh36Di6VuZ5ulNAGbmJABVE6J+DSLRQnDebvWwtQOfLa880v0i
    DuiNHkb9IGKBGsOnM3ak+zW04CbR2gJbJiUU0ePGg+DA6rOBMNJ5vOe8drcBwLJkWyM55n
    NxYrbQFwWPZIDtbRWfmgoKsw2HvtaM4lST1SVG5O2vXLzKUFR6V+gsE10nKFYpFMt5LTfh
    XFLLGn+jc/VCmxVntw0/NrxWdd3ULWjnCOY6d2OOjFZyYrmIG5zZ74S2wSNiKSGL0WA7ev
    IHEhlf/zq9vMYbOHNVCGn5ZXah77zyYc4l1pR3hymzkqvK4WSYItWaVV2unVV1gutRWL+V
    C7tU6EwmBo9ufBWtiLALBlRag0yLNUAhtUWzYWGhzQaq57DPXVC97hVLsJYWnd2q0yetf4
    D6ehr28J7Tsi93+0+94wk6EHa/eX4IiSJ4JEp+clAfGO5en5Hp2rzQBjO9xj7XCYOcCeg0
    Heuc1IyOIoCvaRUibDygF+RK9PPXI1PDdozootqOZtJlbpBbt+1MrG5NzIhw
X-ME-Proxy: <xmx:vSgUa8PHg8R5gCfyF-UobicxvMo0bp7qWqOU1ESwaTVK7FrNqvhJBA>
    <xmx:vSgUa50mhm7e51q0wFxOymXZagPtiJ7hF-Pi2T_ugbhr0gL9-GY0yw>
    <xmx:vSgUa7kRnvdve4vCGdIzySqEwjHlDJQ2qgLq-Pd2WtF803ZPLZk4fw>
    <xmx:vSgUawXsZrx9DoNJUuO5NXzMO_BrFOGM5oUZkZu1orgLoOLHeuhxrQ>
    <xmx:vSgUaxu5kM-KMwc9hxiufO4SfVEqI6sza_V8Pl0kJm6gABbknD6H9b8V>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A02412F8005B; Sat,  5 Dec 2026 10:07:40 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AYXulGLqK7HZ
Date: Sat, 05 Dec 2026 16:07:11 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Lee Jones" <lee@kernel.org>
Message-Id: <27fba7a5-0925-46f4-a522-f54f4108b4ca@app.fastmail.com>
In-Reply-To: <axQRUmXg5T-dloVi@alpha.franken.de>
References: <cover.1791890466.git.kaloz@kernel.org>
 <b7cfc6e2171c2fdbda2b37fb2b9d3816c297b42c.1791890466.git.kaloz@kernel.org>
 <axQRUmXg5T-dloVi@alpha.franken.de>
Subject: Re: [PATCH v2 13/53] MIPS: SGI-IP27: add the Bedrock hub register windows
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Thomas,

On Sat, Dec 5, 2026, at 14:27, Thomas Bogendoerfer wrote:

> why not the name file bedrock.h ? 

I named it after sn0/hub.h, which it sits next to in agent.h, and the
old IP35 arm there already included sn1/hub.h.

I can rename it to bedrock.h in next round if it's preferred.


Thanks,,
Imre
