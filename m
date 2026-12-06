Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559243;
	b=ilBzqjQZI8DOTFPDuQel8T2ht1A+aEactKRuxx4wre0EBJd+5uE776Sv5tJORkAKEXvG
	 Km4VeRTmc2KHZ87WPwwb7fVFckNwpHNtyn/kXt8OTB7EewLKVOTpKy70+LHjnAkrRrQ/F
	 EiF54QkYAnbAAVuAdAcNBhJVVPQYeYVsR1jbLIDLVKn88F+SvBVlGCBvjs0j/pSIEkpYM
	 fMH4u3Zsi8vu2KIcNd2jJgXyuFav05Urjw0WlGmlAGMogSe8IiuOzjIndx7CqefDEeuFC
	 gI68hkFN+b7Fb/X0NGhkj8usV3n8RAGR+gJPTUzpYSGN+mianfin00b3KpvwXOsfSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559243;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gyoaLChBI5Zvh+oRsgmV9fMcN3ZGvGIEX+PV2DT2810=;
	b=pujOj3aQoGrkhvJ2lMLXcAJM0FiMbFpmiXl2TvaFNpb27Jthr48BCzw2RErZeKVRFnOv
	 pnd+Jq2oEyXKMKfsPfxSe+vwa5g+TIYAoAe8zrj76GRgnH+c+v6pfoajwfcSGnc+1thkT
	 woomDLVhn2m4TYnxuMbFlUOQFKdMM2XALLpA1ctNo7TjhR2hYMlA9CDGUG8a3r+dhg5sM
	 tyjPdk8g8xsxVfJLF68/A3cNU8ZT/NhARM69Qa28kpg22/vBBU3Y0Um41XDRktYE+ScWx
	 /zqZW4IJ0AVWDb6FNSdFNp39i+iD/W9s3McJIZ7FEr1NdjbqPPNO0MqsfZawVRrLo6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=x63IiSLa;
	arc=none smtp.remote-ip=95.215.58.4
Received: from mta1.migadu.com (out-4.mta1.migadu.com [95.215.58.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF3E606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF3E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=x63IiSLa
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KYrU8RONxIc0GpI6k3dKgrEPOrAyOaWdmStC3wWVZW0=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796559240; v=1; x=1797164040;
 b=x63IiSLamlN4rlGxnPapPXCS/gKdqf3sqt65dOriOqdEL1EPvnMFVBx8M6dbFL85h2NKMpAm
 Hd2L9+y8X/FX2VHkZeaJZJg5UlBSCfm3sPO6VclQJh4eof0nqz3rw22jlNIvi5fUkUgmzZiGDTK
 q7Ial6UaCK4h6DQ+cTUy572hdy4y50mJjv1gUzYDVxjpOjxNTKalev/yOeIAYldVeKKN6vXwMvF
 DX6XeNI3YgyDJ9sLYyehTZYBvBtbvz8X92rVkuZiTCPiaQTIsBTzBPCvfVroWQjCSwMFAfKkYie
 saMH5ncVUGgZ+bzfqiufMdEVDxzWUz7PQm5Q7UvI46ong==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f23de4a47b2ae8f2;
	Sun, 06 Dec 2026 12:14:00 +0000
X-Mizu-Trace-ID: f23de4a47b2ae8f2
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 20:13:53 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/13] docs/zh_TW: process: add translations of 13
 documents
Message-ID: <axVRgaeALYy45goE@wyuan.org>
References: <20261123110637.172045-1-chenyou910331@gmail.com>
 <axFX9FWlnpyuoXUd@wyuan.org>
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
In-Reply-To: <axFX9FWlnpyuoXUd@wyuan.org>

On Thu, Dec 03, 2026 at 07:52:25PM +0800, Weijie Yuan wrote:
> On Mon, Nov 23, 2026 at 07:06:23PM +0800, Chen-Yu Yeh wrote:
> > I previously promised Jon that if no contributors stepped forward
> > within two months, the maintainers would have to produce some results
> > ourselves.
> > 
> > This series adds zh_TW translations for 13 process/ documents that had
> > no Traditional Chinese version, and moves each one from the TODOList
> > into the toctree of process/index.rst.
> > 
> > It is independent of the "resync translations with the English
> > originals" series sent alongside it, and applies on its own.
> > 
> > Terminology follows the decisions in that series; whole-file
> > terminology unification and the glossary.rst update will follow
> > separately.
> > 
> > The series is based on the docs-next branch of
> > https://github.com/kernel-zh/linux-zh_TW.
> > 
> > Changes in v2:
> >  - Drop the seven labels that nothing refers to (Dongliang)
> >  - handling-regressions.rst: display the zh_TW path in the :ref:s that
> >    point at zh_TW labels, so the text matches where the link goes
> >    (Weijie)
> >  - maintainer-handbooks.rst: link to the zh_TW development-process.rst
> >    instead of the English one
> >  - Collect Weijie's Reviewed-by on 01, 03, 04 and 13
> > 
> > v1: https://lore.kernel.org/all/20261106113545.708896-1-chenyou910331@gmail.com/
> > 
> > Chen-Yu Yeh (13):
> >   docs/zh_TW: process: add researcher-guidelines.rst translation
> >   docs/zh_TW: process: add cve.rst translation
> >   docs/zh_TW: process: add applying-patches.rst translation
> >   docs/zh_TW: process: add maintainer-pgp-guide.rst translation
> >   docs/zh_TW: process: add changes.rst translation
> >   docs/zh_TW: process: add handling-regressions.rst translation
> >   docs/zh_TW: process: add deprecated.rst translation
> >   docs/zh_TW: process: add kernel-docs.rst translation
> >   docs/zh_TW: process: add maintainer-handbooks.rst translation
> >   docs/zh_TW: process: add contribution-maturity-model.rst translation
> >   docs/zh_TW: process: add conclave.rst translation
> >   docs/zh_TW: process: add threat-model.rst translation
> >   docs/zh_TW: process: add maintainers.rst translation
> 
> To avoid excessive noise, I just leave my Review-by for the whole
> series here,
> 
> Reviewed-by: Weijie Yuan <wy@wyuan.org>
> 
> And a few comments (nitpicks) later in each patch.
> 
> By the way, I'm planning to combine this series with the previous one
> [*] for Jon to bring into 7.4-final, so I will also manually add my
> trailer.

* 7.5 merge window.

Sorry for the noise.

> Thanks.
> 
> [*] https://lore.kernel.org/all/20261123110637.172045-1-chenyou910331@gmail.com/
