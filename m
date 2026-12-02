Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202573;
	b=0m2ZSX8qe9R1AurR1om4vIOQ27QnOzT5ItS95werNSahiVmNhpe8aqHRJ88c26H3zVDM
	 koiUY1Z1fOcwHozFTN6uUq7oq6/pt5B7ikpriJYRHVJtN+6BTvTZNjvuRYePg/iTUE2Hr
	 uFKwVy7NkREQMn79zh3zu18Kcu3N9Po+wRMb32OHb0IsyyAmRT+rZkgzQzly5d/Dj7Mww
	 uuOpBQNP/1g1uA2oEwLw8KpKiQy7g4svxrdGFe4bNRlf8uLPB36Ezw26tR+jMyRde7nZX
	 1wc4IlGsUn5+I8WZs/d1l+nIcd/Isi07VeHu/JM4MRfMyQqw2WwhBRjAAt4Q3YsQXpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202573;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JFcr4VTnEHkQAgBmaE21oR7holR3X+Gjr2fAZ5FRpng=;
	b=kNGpQLXdpMT3BQuVB6PYoqAWBt1cJKVKs1Li2NLUN5j3YW3dBfVlRP1mYZKYiSLBrCvj
	 Q9cH3pbR3GLWOHFhByYd7fFi8GhGoa8ykalqKyIpi76JWcGdDETRRXxBCJbCJzp+1tbXp
	 cwD+FTnNwPms+tF5Q5lla++9WGfPxpQ2klvwO1yOIQlws3KwmbMNhf2mXjyN1HEJV7W2b
	 2LHXCrkfdzcrw4ZZerKnVFXAdYO3hNpkhmrH7iM8HF4zGmDKVxVENk7h7JYMSOj+XSybi
	 aqZ30zvF8Lyk5KN+MP9FM7Qm40OQ3FTRq/kUVlJ6i7IGlytuSR1jKHNFhIL/zXpuU/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=a+S6N4ix;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76F20606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=a+S6N4ix
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=JFcr4VTnEH
	kQAgBmaE21oR7holR3X+Gjr2fAZ5FRpng=; b=a+S6N4ixjQ4Xh2oToWpfWi6QDG
	KElYi1z8AOOvyws1JtvB2H6ohPHBsNQ3un6oCSNyMzplDS/oZcnGS6/A6klEWWMy
	igqmTKZZ9EGB/jPr9JX/Bx2QddRmJFFye0L8OTdSTnUKGqRx9W2ub9G4oubQOx5F
	ug9bO710VwYFfTQ14=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHST434A9rIyQcAQ--.752S2;
	Wed, 02 Dec 2026 17:09:11 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] drm/panel: novatek-nt36536: add 40/24 Hz modes, fix lifecycle
Date: Wed,  2 Dec 2026 17:09:07 +0800
Message-ID: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgDHST434A9rIyQcAQ--.752S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KFW3tF47ur1rZFyUZF13Arb_yoW8Gry5pr
	Zxtr9IkFWDA3y2yan3A3WxWFWfAa1IyF9rJF45Ca4UZ3WUuFZ0ya93G34YqF98Krs7ZFnx
	tFnrJFykua4DAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkvb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r1q6r43
	MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJV
	W8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAI
	cVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07j0HqcUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAwsT

Changes in v3:
 - patch 1: reorder the 40 Hz mode so the list stays highest to lowest
   (120/60/40/30/24); patches 2-4 are unchanged since v2
Changes in v2:
 - patches 2-4: add Fixes: and Cc: stable, the bugs are in the driver
   since it was merged in v7.3
 - patch 4: state in the commit message why the guard is not moved into
   drm_panel_enable(): that function is void and "prepare never called" is
   indistinguishable from "prepare failed", so panels whose bridge ops do
   not call drm_panel_prepare() would be skipped as well

The 40 Hz and 24 Hz modes were measured on the panel. The lifecycle fixes
are build-tested and boot-tested on one board using this panel, not on
others.
*** AI-assistance disclosure ***
Prepared with the help of an LLM coding assistant. The author reviewed
every line, checked each claim against the source tree and ran the gates
quoted above; the design decisions and any errors are the author's.


Qianhui Xu (4):
  drm/panel: novatek-nt36536: add 40Hz and 24Hz modes for CSOT
    PP8807HB1-1
  drm/panel: novatek-nt36536: finish setup before attaching DSI devices
  drm/panel: novatek-nt36536: power off on any prepare failure
  drm/panel: novatek-nt36536: reject enable when prepare failed

 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 74 +++++++++++++++----
 1 file changed, 58 insertions(+), 16 deletions(-)

-- 
2.53.0

