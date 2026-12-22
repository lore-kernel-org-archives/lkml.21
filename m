Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957490;
	b=Xz58z/pQT86g0AyW964znGZStosSf2nRHyIMY1aqwhSsl2x+ukRRn4oX3bCCDrqHhhMU
	 8UMUi7yV5iAU3BZXrOIrNEZHOa5vmdTUeVxvl+ICk6UViuRtX6/QaNk2rfYWeXcc2XTei
	 XQTNsSVJ9J3pj6pwZJyppvHXlAhLOwN+JFVyjOFAtGGQun23gBh80JIOg5dFSJXV4yry9
	 M0aMAXwz+8BwmcyRO9uPCR+VixvOoMCHo6iRutW//OU3gqIwtAKrvunCV/s4xsopqPeHk
	 GWXOhPQa/XfwntqvEykNNoXkKCLpAT8c67Cj2ORCfdszsP6rYcImR5la2KpsGkikRBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957490;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AohTE0AY+Otp0/AkY6b7Gn4Cu35i1NBWjZXXrgPfO5c=;
	b=LM5aif46m9D3tDmc+nF3/eS4DKEBk0sGc8GUEvZmiIcWl0thNyrzqe1qK4v89VCLm2v1
	 ze3o5aehksr/UXwwQrxYKNefdeOjx6TK0dxKB83MERsTK9ygWtco59M52KJO/apfIw3Y0
	 zvWXS26uQsQLEh8gl77CI6V7NEOOGwYri/f0U7jv1sPygGzDezv0sE1BIzSkasmDUKOQI
	 Ox+f8FEzM8Z4twWoZ0IipX0M0wv+sk1347rC2zJah5gr87CFt4p5hGIpFT6UCYogqFwtm
	 dHEhWZTabtcrfIY0xYHEcsDEA7wjqs1z+hNUxUv3/w59w3MrqkxPjd/vaP9fi89/Twg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LMIkgSRr;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84981606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84981606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LMIkgSRr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797957490; x=1829493490;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=AohTE0AY+Otp0/AkY6b7Gn4Cu35i1NBWjZXXrgPfO5c=;
  b=LMIkgSRr7EhURB1IKbNnOmNqC+eqHhshuclnemSp5ehYZsURbDCij0me
   ChpaWwlJgFi+hID5ecjcCx0rRTXOv6rArZcl6xrldGprGXYhp3OxnqVAE
   bKiO2HIqPJq10w54Yjht2uJnsy+Msv6ljr+FGuXJoGO7oPxHCyYFCIZZR
   6GYmhYLHoglRxFenKbB+DD2zY0gHHirKYUHV+g20mihE0sa4xOcJl7Vzh
   DpmZFgPW/3rUx8eM9rOdVw51sJnICQMblUIn5VmnDkuX+Z7yxKZZnhOPH
   8NFqbsiOo+vXcq3YW5Sv6kQeMI9VvLpflIyv31qDsFl2KJGgP2UEIgGAq
   g==;
X-CSE-ConnectionGUID: S1mg+EmvQ0C0Nvt0SDVTaw==
X-CSE-MsgGUID: qogh3uOcTkCvf09u+WKpeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7093467"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7093467"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:37:55 -0800
X-CSE-ConnectionGUID: 9lhn0dsAR/it6qbPLUuiLQ==
X-CSE-MsgGUID: HGqyLi7xQI6W6Nq0sH8HHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19401829"
Received: from smtp.ostc.intel.com ([10.54.69.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:37:49 -0800
Received: from ray2.sr71.net (unknown [10.125.111.39])
	by smtp.ostc.intel.com (Postfix) with ESMTP id B038D601D;
	Tue, 22 Dec 2026 08:37:48 -0800 (PST)
From: Dave Hansen <dave.hansen@linux.intel.com>
To: torvalds@linux-foundation.org
Cc: x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Hansen <dave.hansen@linux.intel.com>
Subject: [GIT PULL] x86/cpu for 7.5-rc1
Date: Tue, 22 Dec 2026 08:37:27 -0800
Message-ID: <20261222163727.3466394-1-dave.hansen@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

Hi Linus,

Please pull a single x86/cpu change for 7.5-rc1. This one is short and
sweet: the script that generates the "old" microcode file only ran on
the base directory of the microcode repository and missed an image.
Add the lone missing CPU model.

--

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_cpu_for_7.5-rc1

for you to fetch changes up to 9a47304ed696e0b56dafc5a590625d5a9949bd81:

  x86/microcode/intel: Fix missing Broadwell-X in old_microcode defines (2026-12-14 11:51:51 -0800)

----------------------------------------------------------------
Fix missing Broadwell-X in old_microcode defines

----------------------------------------------------------------
Magnus Leatti (1):
      x86/microcode/intel: Fix missing Broadwell-X in old_microcode defines

 arch/x86/kernel/cpu/microcode/intel-ucode-defs.h | 1 +
 1 file changed, 1 insertion(+)
