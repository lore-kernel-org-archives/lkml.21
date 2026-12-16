Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408522;
	b=WtQeR923Ko2wWKb2B4ZTR9bBMvp7msbjFuNZHG/oZKZ70jTxB5jltFERbgkxiNUPHQDb
	 snuIQXR95npRhFqplVWs35y6JNlmgStZKy5zaf4RgmszvnLO2L9R3O4CK0G3ohZLBfWJ7
	 F1lw2JGDsAoJbrQnwhh2m6djPma0LjCsv25yNR+Q+cOXCqQ8fsItd1+F/2CBfJmJJh9hn
	 BA5+pE3N3SoB54XQXFZxam3ujHYpESQxcxAKWxkOKhUjkBoEmK08CjE4eOt9UZv3dO46v
	 UMOE4Wyla3QkkCm77dr1ODwtT3J4XloKWNGiC41JyeImXXYjPv1EC5VK9ygKCKFdYLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Eldp2auOEFkMmQFn2q7B28y5vlRZOlgJG4hQxWfP1XQ=;
	b=H/V1l5A1bqLeZfA+/KI7UZS+E1lXpAVf7D30tHFvNLU4o3UHTSwKa7i2ICqUZT7ZtbDc
	 pv4W0LbqT1imEzuU/0owM64Yyhkzs+9xphMskk8ujPD8eWCTomsOTnvfvccTVVoE0Xw+0
	 YM2BKZn54Ms+HoOT9hTM2KdliO32xe3sTlDDyb57nVn6ZYzUwfXerPdFMIWzCJE8wfiA8
	 NCa1Omek+nLZEwfTfC2kral4Dl18+WNl/UEdHd/1/Vwp/c4kktXsbpGUBh1cMlKRNvrqf
	 ikaE1/fDnhPMqi/yt5lWCUvCFnpedAU5K7pIueeieICDn4CILP/+sNushFuzfzKh+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VjsPLCta;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B445606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B445606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VjsPLCta
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797408522; x=1828944522;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Eldp2auOEFkMmQFn2q7B28y5vlRZOlgJG4hQxWfP1XQ=;
  b=VjsPLCta/oDorV6kcs25T5gQqhzgVfdB1RR7Vo9O5pra4vPyJDJsSr6z
   t6qwFUSpXGMd9fkaLdaqPZsPMNnqmAL2cRQJFfdsMJPP5w363ht6i/hRF
   A+EYQQzs5LAL97MdzkcweeOuXqN9EHPw4QfGJhX2g9jfBkeOtw+coIggv
   KX6lsencTFg2QZEXig8WZ6SmiQFwfZ6VhR0XeJuQClsz6rIzuAO5WtO37
   XrR6FjiA9IyIKHTCUa5XwTSPTkva8GYZBkHG/cIBvQn3SdwepfWj4HUNh
   uBp6573LInLvUE92WwzfffpXdUhxr/tIQB7XsJMHlIDd5j0iC5vPMAf4r
   Q==;
X-CSE-ConnectionGUID: GEh9du/CSG+fhmK1+wf7Iw==
X-CSE-MsgGUID: T9YUV0LNSPmrmnH2SfRIrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6440700"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6440700"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:08:35 -0800
X-CSE-ConnectionGUID: vKwipGpWQGK5CxPI7NsTbg==
X-CSE-MsgGUID: qbAI5lB0Rj+hxbfWW9AULw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17178644"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa003.jf.intel.com with ESMTP; 16 Dec 2026 00:08:33 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Peter Nouza <pe3cek@gmail.com>,
	Tobias Laas <tobias.laas@posteo.de>,
	Laurence Oberman <loberman@redhat.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3][PULL REQUEST] Intel IOMMU fixes for v7.5-rc1
Date: Wed, 16 Dec 2026 15:55:20 +0800
Message-ID: <20261216075524.2117895-1-baolu.lu@linux.intel.com>
X-Mailer: git-send-email 2.53.0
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

Hi Joerg,

Three critical fixes are queued for v7.5-rc1. They aim to fix the following
issues:

- Shared root-bus PCI functions leaving RMRRs unreserved
- Haswell superpage faults when igfx is enabled
- VMD hot-remove dropping shared IOTLB cache tag

Please consider pulling this series into the iommu/vt-d branch.

Best regards,
baolu

Laurence Oberman (1):
  iommu/vt-d: Don't unassign cache tags for real DMA subdevices

Lu Baolu (1):
  iommu/vt-d: Share RMRRs among functions of a root-bus PCI device

Tobias Laas (1):
  iommu/vt-d: Disable superpages on Haswell when integrated graphics is
    enabled

 drivers/iommu/intel/iommu.c | 72 ++++++++++++++++++++++++++++++++++---
 1 file changed, 68 insertions(+), 4 deletions(-)

-- 
2.53.0

