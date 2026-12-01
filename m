Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167682;
	b=rVapaAs/+KSUtDvkEtuQoIMsNetzYSAnMBE4U5kB5MIPLcQi+CVybz+SPIdZlsvXA83X
	 0FwlJ784TLMtrAUgjDqxd1eJoYLm+SQ/2NsROGFZV/K6B55PLZWUkpAcNsfWhEi4V3qnL
	 UvmXJXOtGBsJtyBulc7BrE7RHgetIPhRQ2xYLs7hMgVWUu9fTdZcvoF75l4ET7LO7UmlJ
	 2opUquyhZYgcFQcevsp52v+cUPUos9PIsBQ/YDQj1E1yYkA9HK2607InjEeLcdOINViMh
	 HeTGPyPO33lv3lYCToC2PrlrW8ATMO1HtcrE5SV2coBtQ1kcDPA6VNh2LLuZpiUkhuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QEoD3QlqSggpFvwY1n/YoqKddsckF7ZsG8q7gvRfgPY=;
	b=Id7LVvo5UkzcaQc3RDSI/FU1a5QZXbes4urzDvO/p7d/VkLwmgtqTPjpWazH+mePSfgU
	 Fr0ZwPHXH1BcVPGE1+HnaO2h+YL7ThrN9iyh6i81z+HgtpkPtb138f/tAM51X8/or6tR4
	 ocdkUaPnFnk4gqJKeHDM0ksmjcO2BmwpN+qdIN/HhEOUOcewPhzzKk3WP/Z6sSZqNyOQr
	 SpnQPV9iLFe2USvVj3HsHB9x2YQ8DFntuJ9rO44N1iP8QfEBY+hGbGEweMNIhoKgi5YH/
	 7ZE1A64PmUOwdsnC0AswJFKQ8TY1E2Y7EyF7+emlfrbzexGzhuvwb+lg0b83liSmMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+YGTDqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7306606A692
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+YGTDqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25CBE1F000C1;
	Tue,  1 Dec 2026 23:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167682;
	bh=QEoD3QlqSggpFvwY1n/YoqKddsckF7ZsG8q7gvRfgPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l+YGTDqWahjvSl4/KwYXjTv9hyS0JKuJ0SNiIaHEVOd50MMVcx4qMbJ9GAnanKnbW
	 QdpqLqHelVmL5gp3x6TZvE+p5RcSm/VvRkGKpU+EvLx5jS8083znWYUy5xzZP96mu8
	 pmlUgH7933Tift2lq+Hd/9aUkjho7lNY6ecTyjN9zGRvAIbJgDF6Iw3gP10vwcJ8h3
	 9/jg1aHbIkuCKsi97/lE05rgSiIsGa/qp3sEQGbvqVNZcyalJ03ZzbibsXtA8g+CNO
	 z6dDsQjTiGGkdsdvy2nJGBGz5QvQN+EM9Sdcv8B+mdWI/K/WnMk/vtxOZ/K105TKHE
	 X02ynya7F7M1Q==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 7/8] nvmem: use const APIs for legacy sysfs attributes
Date: Tue,  1 Dec 2026 23:27:35 +0000
Message-ID: <20261201232736.537847-8-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232736.537847-1-srini@kernel.org>
References: <20261201232736.537847-1-srini@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Replace the deprecated non-const sysfs attribute APIs with modern const
variants.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/nvmem/core.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index afe9d3d66914..cce034865085 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -193,24 +193,25 @@ static struct lock_class_key eeprom_lock_key;
 #endif
 
 static ssize_t type_show(struct device *dev,
-			 struct device_attribute *attr, char *buf)
+			 const struct device_attribute *attr, char *buf)
 {
 	struct nvmem_device *nvmem = to_nvmem_device(dev);
 
 	return sysfs_emit(buf, "%s\n", nvmem_type_str[nvmem->type]);
 }
 
-static DEVICE_ATTR_RO(type);
+static const DEVICE_ATTR_RO(type);
 
-static ssize_t force_ro_show(struct device *dev, struct device_attribute *attr,
-			     char *buf)
+static ssize_t force_ro_show(struct device *dev,
+			     const struct device_attribute *attr, char *buf)
 {
 	struct nvmem_device *nvmem = to_nvmem_device(dev);
 
 	return sysfs_emit(buf, "%d\n", nvmem->read_only);
 }
 
-static ssize_t force_ro_store(struct device *dev, struct device_attribute *attr,
+static ssize_t force_ro_store(struct device *dev,
+			      const struct device_attribute *attr,
 			      const char *buf, size_t count)
 {
 	struct nvmem_device *nvmem = to_nvmem_device(dev);
@@ -222,9 +223,9 @@ static ssize_t force_ro_store(struct device *dev, struct device_attribute *attr,
 	return count;
 }
 
-static DEVICE_ATTR_RW(force_ro);
+static const DEVICE_ATTR_RW(force_ro);
 
-static struct attribute *nvmem_attrs[] = {
+static const struct attribute *const nvmem_attrs[] = {
 	&dev_attr_force_ro.attr,
 	&dev_attr_type.attr,
 	NULL,
@@ -339,7 +340,7 @@ static size_t nvmem_bin_attr_size(struct kobject *kobj,
 }
 
 static umode_t nvmem_attr_is_visible(struct kobject *kobj,
-				     struct attribute *attr, int i)
+				     const struct attribute *attr, int i)
 {
 	struct device *dev = kobj_to_dev(kobj);
 	struct nvmem_device *nvmem = to_nvmem_device(dev);
@@ -412,10 +413,10 @@ static const struct bin_attribute *const nvmem_bin_attributes[] = {
 
 static const struct attribute_group nvmem_bin_group = {
 	.bin_attrs	= nvmem_bin_attributes,
-	.attrs		= nvmem_attrs,
+	.attrs_const	= nvmem_attrs,
 	.is_bin_visible = nvmem_bin_attr_is_visible,
 	.bin_size	= nvmem_bin_attr_size,
-	.is_visible	= nvmem_attr_is_visible,
+	.is_visible_const = nvmem_attr_is_visible,
 };
 
 static const struct attribute_group *nvmem_dev_groups[] = {
-- 
2.53.0

