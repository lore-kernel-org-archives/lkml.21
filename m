Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629190;
	b=b/19pV/X3ZTDiv6JOWtPcGGg6zO58uKma2IZWKfwXLYZK4MsGXl1CM7d/RUPmqBSW97i
	 TgHmhgn87TiyNw9yIhWB/03Bhr+Xa1HVCj6CQz8KDXorjKzZpD9eGTYaw0tDhWwGn4ZTw
	 +lWF0hteV8SkEnbIx9KwenDKksODTIVA2epSo4UK860MTzTrJP/jS+2lBJ9MoTRatS+6z
	 tR3TfZh+ff5vRFR79exghWqtQYhwvop3pffjl1LPe8laCVwdLI3B2wLbHTqlfBeM6PqAg
	 tJdC0/2PhGee8wVj4WxYFTSFXsrTVMIVNzlJQ9IeCJBysmHgoS9FN0uLxwvaO46LOXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629190;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kel+mfvNQllV+eZZX2rMV2FIBrfJAzCOTykkJFVBt/s=;
	b=oIAlhJQ+06RuymO2RxltR7LTk59m8pyN/bPjy58Vp6Jz9gqW/rIfDYRZo3xQA9skXxXg
	 T2jpU9WG6d+XOb/mLnUist0QLdACjJH19Ypb5jQPWO7sC+XLmtd6E4Ch0IPEXWqjmEUme
	 cUPZW1IV1VZiz8wbbsVjV7hI++f3YY7Kr/RHVN8238UZ5b11Up3UHjJmyoYcuR2j2Nx0I
	 4EeqWIi6a2yEqr4KByIo6Iro7bylLtZc7rF9lE3HBYeofX1RGRA5RuQlWQq6ryHGD2PVB
	 DDyhzGi8THTi266X94VjRdfv+m4+eXhSwV+Mu4IFljGP1DEPUfkgP2n5FR9bLPQzs+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32CBA606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 8391E246041;
	Mon,  7 Dec 2026 08:39:48 +0100 (CET)
Date: Mon, 7 Dec 2026 08:39:47 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Elkin Cruz <elkin@google.com>, 
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>, Runyu Xiao <runyu.xiao@seu.edu.cn>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/7] iommu/vt-d: Set up scalable mode context entries for
 DMA aliases
Message-ID: <axZiiaVsQr4TJRRH@8bytes.org>
References: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
 <20261207063418.2193300-3-baolu.lu@linux.intel.com>
 <6daefcdf-7b16-480c-b650-70ab3d0bc45f@linux.intel.com>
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
In-Reply-To: <6daefcdf-7b16-480c-b650-70ab3d0bc45f@linux.intel.com>

Hi Baolu,

On Mon, Dec 07, 2026 at 03:26:06PM +0800, Baolu Lu wrote:
> Sashiko reported two issues regarding this change:
> 
> https://sashiko.dev/#/patchset/20261207063418.2193300-1-baolu.lu%40linux.intel.com
> 
> Both of these are known issues that should be addressed in separate
> patches. For instance, a potential fix is currently under discussion
> here:
> 
> https://lore.kernel.org/r/20261204113040.11660-1-catoipan@163.com

Might wanna re-send with this fix included?

-Joerg
