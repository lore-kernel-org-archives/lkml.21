Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.13.118.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443272;
	b=0BJN1ECmzHuO4GIDtGos2qruQ9ilJurTwZEp3iRZ8U9QaqYaUd7B3K6L1ENNGGLis1Wu
	 vFJrlR+rHnzSz3VqZlJ4MQZHQg9Si+5n5EVDIVb61L7kQO0OYewqjjdeDNBERc5dvEvxm
	 HOw6DDjVua/zPW7W4fXGcMd76xLLg+uxD08kfqIRvodJOc0MNLNhs9uWbRsTKd7+bAnDW
	 6WNZ2e4qeOvkipGsydji1SDCpJLndDz2TYcmqWO1eriXjs3CYN1f/Ws6JMiVEYdu2pfN4
	 xxw634zlC8szdWGUgeFU3nK9gUyMf9mYmbelEXPQFx5oQTZP0r20m0Pi3baWVeBdBaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443272;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=CW+abFf3cHKXuhRp/E0Tf9nH33EHXsnnUgp0hjqsmxI=;
	b=2+3te/prOa5ULlrLSerw0hQL/XJn42SLX6bJhRSudG31DL2R0I1srrKQpM/s2BOTL8RC
	 HJ23TRDbzhfwBLpXOgu/CYGPSiVFSkapIv2HAaw3EhwO6o9TRk76syLYTZ2NqdxU+Xfrw
	 /nKiCWt3Iep7IZsxG0uQzEB9ZzyvnbUSrXG8Z3jL5oYPjSVMZG0Vg7gy3JlGSRRd8n7lQ
	 705tOfBJEUoBkLw1HJD/+a2YKoWNAwui398nzntBZwCrTLfHDiVJKa0OFA+bmk4ay6Ewn
	 NElrT6mqGxJIOMgEQmjM2jkS6utE4Fwr/AqQlwMFnYrWoUbEKmTyGnnTH+nLfCvrbig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asrmicro.com;
	spf=pass smtp.mailfrom=asrmicro.com;
	arc=none smtp.remote-ip=210.13.118.86
Received: from spam.asrmicro.com (asrmicro.com [210.13.118.86])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF765606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF765606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asrmicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asrmicro.com
Received: from sh-exch01.asrmicro.com (sh-exch01.asrmicro.com [10.1.24.97])
	by spam.asrmicro.com with ESMTPS id 6BS7Xflp025089
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 15:33:41 +0800 (GMT-8)
	(envelope-from xianhutan@asrmicro.com)
Received: from asrmicro.com (10.26.130.183) by sh-exch01.asrmicro.com
 (10.1.24.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 15:33:44 +0800
From: Xianhu Tan <xianhutan@asrmicro.com>
To: Manivannan Sadhasivam <mani@kernel.org>
CC: Linus Torvalds <torvalds@linux-foundation.org>,
        Bjorn Helgaas
	<helgaas@kernel.org>, <linux-pci@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Rob Herring <robh@kernel.org>,
        Lorenzo
 Pieralisi <lorenzo.pieralisi@arm.com>,
        <kwilczynski@kernel.org>, Mike
 Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        David
 Matlack <dmatlack@google.com>, <ilpo.jarvinen@linux.intel.com>,
        Arnd Bergmann
	<arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>,
        Sebastian Reichel
	<sebastian.reichel@collabora.com>
Subject: Re: [GIT PULL] PCI changes for v7.5
Date: Mon, 28 Dec 2026 15:33:42 +0800
Message-ID: <20261228073342.4137418-1-xianhutan@asrmicro.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ay1laqjLLcimnjYA@debian>
References: <ay1laqjLLcimnjYA@debian>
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
Content-Type: text/plain
X-ClientProxiedBy: sh-exch02.asrmicro.com (10.1.24.98) To
 sh-exch01.asrmicro.com (10.1.24.97)
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:spam.asrmicro.com 6BS7Xflp025089

Hi Mani,

Thanks a lot for digging into this and for the quick fix, and sorry for the
trouble 85658db5ce93 caused.

On our ASR platform there is no PCIe Switch in the hierarchy: the endpoint
sits directly under the Root Port, so there is no intermediate bridge that
can be runtime-suspended. We can't reproduce the "device behind a suspended
bridge" case here, so I can't help with the validation either.

So if you are willing to take over this fix and drive it into a proper patch,
I would be very grateful. I'm happy to help with review, share the background
and test results of the original commit, and test follow-up patches for
regressions on our side.

Thanks again.

-- 
Xianhu Tan <xianhutan@asrmicro.com>
