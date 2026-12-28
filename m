Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436294;
	b=RD3tr5HUbUWIgPcV/ydXCXgU160z7Z/8ds+tO1FBjfkwua4sLJ7EOoRmOV+Di66+NL/R
	 sBp75vMPwJrl/CZ4LZQY6DAFKdX6SUo2iHs/EInKe/IShNehRhRtCPjcOaj6XpnW8Qns+
	 Vr7Jzb8SNYhrffpVnaJRmyCpYV4RpkrT1xZRw2+7ZCpVqWox2ZZgFaOF6PnQNcKwjIiYe
	 Zys6iOAZ4WCdqwA/JtUgeedrFnMokVOCO5JqZFXe0RC5lJsryKYPrpOJ4SnR/n8Vod2qV
	 Puc74Hh3uNHJUrVs9t0KHi0RDE8/CJLAiM7dYYvf8BJ+SIO+tVeGaeWcfyrX/QrGg4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GzaxedNewkKzsbkMwDOTBNFz0d0Q07jSHgB3MMd/nh0=;
	b=bKonI1J0A++OqNec86uf/1gk63VmZBa3J1Y8nOV15xVuvoOqQcyFN9YDD9b9i0oTwlX3
	 /X2WYC3ECFLoo0u2GdugzrjKqpcVi/5qHYh/akovptjjgVp97COsI26wLOZ1N8DiDl8IL
	 lqlhVax3IvYZ2wN9ZrS1rWVaS5zFTd7Vfe93C96JNxUH7x+ILdzRFeW8F2/0h1GKbVRl/
	 sI+hhDhLWlqcA/D2gWEttHItDvocjZaZ+RVSNAhHI5WdCbHtR06ntF31YH89cqoyhIcX4
	 VDJH4vM/MEc2oyKl6SU6OQ0lPD0tzWkhkhYIVYqTG3KfEF5ESri9P+QXc2be3vd+//A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Sp/7ZE85";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxgZyNVv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD572606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD572606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sp/7ZE85;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxgZyNVv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p7Zk847504
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:38:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzaxedNewkKzsbkMwDOTBNFz0d0Q07jSHgB3MMd/nh0=; b=Sp/7ZE85FbBVZXHE
	PqdCyFwoXqmThtTO1kZUPc5D4w3gNBiVFz9yUDbQ8vjAkgyAC3sA+f/AJuDDXX3L
	Gx+WbDWmfH2/T6cZ/jd8x5BpPBF5wo4+n59WnxFo+3gYFei2PxW09Uw0F7uKKXxN
	40MOWZfxOvOeibq62VXXhuKz/GKLJW5krYe2WATdiyzTqC0JLeejXIYS2TKJ6mrf
	YDqdUnEXQeL4X9wH2HhAxDM1uOow+0exPlVfug+VlS6cjjANwVhtjW/3C3eMICgj
	TGTCaMdAcNTDRJ4TrQnYVDDnwzzZfaLyiYGe4/WVAtnZWlHNznbZCy4/Di1zVHKG
	aXqEZw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfkyaw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:38:12 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0ac2d8225so52384415ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436292; x=1799041092; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzaxedNewkKzsbkMwDOTBNFz0d0Q07jSHgB3MMd/nh0=;
        b=GxgZyNVvnhurRdcSClap0Xfv6/u91VyA2aiJpVUoJ7u+kbwlCfPkVHhLZZmRXgFR6n
         n+BXCYcW2C/7SE44bNcrusPC4QrpvSDmYSZdVSzH1YC9P9TACQSq+j8HcEz1Cx+7DXYw
         7/AI6sR1CJKOs7hDmg6EUN0tFHfw61pscYgOuIbQsMyskSMGSSPWGUzV0pmCPdaTg/Xu
         16SLJwBuLJWO5uTirLOBpic/6YyZa2oqcFcln+ELah/35hKX89JFRmuq4yt+vYlrDDg2
         qSbowC9syslK7jWLrKQ2rjM53FSncz6cL8pqjkWLRMxRWlljlqo4A9p0iwFcbyHPgJPR
         XTcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436292; x=1799041092;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzaxedNewkKzsbkMwDOTBNFz0d0Q07jSHgB3MMd/nh0=;
        b=GAXC3YrzZbhGTx3e/1hNvNl91rnFPp8sg/W/jKkI4fmNRzP61+uGrsY5CGm3vz/2Jz
         FLK8kFJxONZ/bR80WGsEWSDbt97ae5kVpm/sD6kZOt3ycT6zHTOPPwkR48OSvZRmovFT
         72griN6AncLeftfU7ZYNPDmf/zBGHEUzRWX33it3LvpCIueOYZ4hU41T9f/QNPcw9qp9
         Lp3BXgUGh64Fbi6XFUn/zsDAS2V5nlnu5iuD5JgWfCyF9KHG5fsAJYL+OgFaUike4Ggm
         0Xtcl2z1/5FSEjC1qA0PnpTxCL42km2xpOxCfGnvGEaNOeVVasDvukC6Is7elkBfW3h9
         sAfw==
X-Forwarded-Encrypted: i=1; AL+hErFB1p724GqyiPORxMHmu8V/Ucq4P2h2JbQfSoMDo3yBc5cClcfdEyxIXSrBkqDpTi2K4yeeereikX+4H8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOZ3x/sUHk0yb0VH9pz2EIQxFjmGNfclS7E3Xwj7AITIebvYuw
	O7SmVO8G32V1DrEmLh41hgltDiCJAKAFZoJtQ+7W1Tv5ucwad2VbyYZdaKFcNCZ4EZ7uK5as9yr
	92/0oGAuFysaqP8mJ5ryjKPd2O9ZtO+EORd6ni1oPP3mlMUlnWPBoHZKGRpIlT0G6EsI=
X-Gm-Gg: AZFdTZcequ/Y6i8FFxxs94Yq4V8XAhy0uCZ40E8djrmwD80tKc7+7kewbWM3j4OkAeR
	HnB9O6s0w8C44f9w8tZeKP/DQjp7y2tj4ktUMXU/Ij9v/txSsnY5yVLWW7s8Gs7O41skmG/cEfx
	bwTkYT6jNhuSE8HNY63Gw5RkHYd0f0Y/7M0YVAL0MHgFoLw/iqgZ4AOhWMYRkrr+/XlH0+31EzJ
	Pi8xZIYPc7SirHjlYLOfTlMZQ2HLz3zjVlobmXM9Ug9n4QSxbblUeFlmoYeuOBNWiwDcx45TGS4
	rmQe5Vk80Cc7idm2QFWFUcClENYNHiIx1DR8pzak40LOWmNHH0MUrN27M9gweBeBL9CDtpNYMS0
	aL8LlLGetuakJ2SAEmtQbhkw5ZVVhFvAOeJsw+RzhiJp7lI7VhErYoOfBmWQYAUJTEPysDTL1am
	J6lzUF4jd9Qab2F5s=
X-Received: by 2002:a17:90b:1847:b0:3bb:71fe:c159 with SMTP id 98e67ed59e1d1-3bbbb8e2c22mr15117539a91.57.1798436292021;
        Sun, 27 Dec 2026 21:38:12 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3bb:71fe:c159 with SMTP id 98e67ed59e1d1-3bbbb8e2c22mr15117505a91.57.1798436291414;
        Sun, 27 Dec 2026 21:38:11 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:38:11 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:47 +0530
Subject: [PATCH v5 16/26] accel/qda: Add DSP process creation and release
 to the legacy shim
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-16-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, rob.clark@oss.qualcomm.com,
        lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Tomeu Vizoso <tomeu@tomeuvizoso.net>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=16566;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=D/BFcPrUhvYnivSZEtqxqGHQpSH5p3prWOoVDjTSntw=;
 b=oprPLZlpdZpTYV63Pgo2pOXmdTpS1S5DofYCTRSI5kM1AEM47yyFi8IjDeg7YCMWVXzi0u6td
 5vPXH/HGJhsAv18LXA64XNjPkZoK6LcoCCup2oAhvOm1/he5Htp9cbB
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX2DhXujxAtfBx
 l5Xyjd7NMj2eig5nsh2qfzyTW8n4mj55BbE+0QaBvL1M36db9ntmY5PV7UZyEF6XWr6SUcVEjeW
 yXvFkAx4Iz/dBQF6lILYUchoSo0Tdrh6L9HOCgArsKJxhyWlVZPtSAXM3Hh6dP00M9BsqZJqIdt
 Yh/CU1FZbaXGBLOy3cugBtfREy2ZU49iVKSd9f/nQib/EFF4mJ2Er2GuTWdEpV903631viHHLCh
 ri09L0qCPb7AL79AP98oXYuifeyZj2FaKQsaeinsOvckdrmdpyAbeq3n3F716DXVkwguZqGUVuz
 edbkEzviplPCcT6mGTGYcXgLd+w4pfEZ1tfSL6fanAJ0x77dzIufrtrOz5uRKT3yaoLSZrow4Gb
 0pBnlfmPjk7tCYDR6vq5+azzxL8wDr2XZvAjhk17tlXtQP+11R5PncI02J+oKBFBZnqPmM2tBuw
 3Apx/v0g40LZPS2N6Zg==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b31f5c5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=bhCSTfS9WDbUV1BpggoA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: nFdqpkIGjNTKNQP4LZGmbN8GB2YSuMFH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXzc8o3Ozzk/Px
 vpsO7JS/ZDoSfiC9/GKJIZO5+V43AGATybiRuV+4XUV8QvGRkvreLivIfJOioi+DnXxlg05tD4B
 1zfk60ho+qOqMOsofejBB81RXhJYCmg=
X-Proofpoint-ORIG-GUID: nFdqpkIGjNTKNQP4LZGmbN8GB2YSuMFH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Applications written for the /dev/fastrpc-* interface create their
DSP process with an ioctl that names the ELF image by file descriptor.
Serve it by importing the descriptor into the session's context bank and
creating the process with the shared creation code, which takes the
already-imported buffer in place of a handle. Closing the file releases
the process, as closing a DRM file does.

The old interface offers a secure and a non-secure node per domain.
Mirror its rule: on a secure channel, a client that opened the
non-secure node may only create an unsigned process, and only on a
domain that supports them. This sits in front of the shared check that
a signed process needs CAP_SYS_ADMIN, which applies to both interfaces.

An ELF image passed as a bare pointer rather than a descriptor is not
supported, as there is no buffer to resolve for it.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c          |  2 +-
 drivers/accel/qda/qda_drv.h          |  2 +-
 drivers/accel/qda/qda_fastrpc.c      | 35 +++++++++++++++++--
 drivers/accel/qda/qda_fastrpc.h      | 17 ++++++++++
 drivers/accel/qda/qda_fastrpc_shim.c | 65 ++++++++++++++++++++++++++++++++++--
 drivers/accel/qda/qda_ioctl.c        | 25 ++++++++++++--
 drivers/accel/qda/qda_ioctl.h        |  3 ++
 drivers/accel/qda/qda_legacy_ops.c   | 43 ++++++++++++++++++++++++
 drivers/accel/qda/qda_legacy_ops.h   |  5 +++
 9 files changed, 187 insertions(+), 10 deletions(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index a86c8d08deb4..c747774fdc5c 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -117,7 +117,7 @@ static void qda_postclose(struct drm_device *dev, struct drm_file *file)
 	 * it any more.
 	 */
 	if (READ_ONCE(session->init_mem_gem_obj))
-		qda_release_dsp_process(session->qda_dev, session);
+		qda_release_dsp_process(session);
 
 	qda_session_put(session);
 }
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 0b0dcc62c516..ba9d9f59e282 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -179,6 +179,6 @@ void qda_session_get(struct qda_session *session);
 void qda_session_put(struct qda_session *session);
 
 /* DSP process management */
-int qda_release_dsp_process(struct qda_dev *qdev, struct qda_session *session);
+int qda_release_dsp_process(struct qda_session *session);
 
 #endif /* __QDA_DRV_H__ */
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 1eb26e30ace1..390a40dd33f3 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -930,6 +930,27 @@ int qda_fastrpc_invoke_legacy(struct qda_dev *qdev, struct qda_session *session,
 	return err;
 }
 
+/*
+ * Use the ELF buffer the caller imported itself as argument 2. It is checked
+ * as a buffer named by handle would be: it must be mapped in this session's
+ * context bank, and the image must fit in it, as the DSP would otherwise read
+ * past the end of the buffer.
+ */
+static int qda_fastrpc_use_elf_obj(struct qda_fastrpc_invoke_ctx *ctx,
+				   struct drm_gem_object *obj, u32 filelen)
+{
+	if (to_qda_gem_obj(obj)->iommu_dev != ctx->session->assigned_iommu_dev)
+		return -EACCES;
+
+	if (filelen > to_qda_gem_obj(obj)->size)
+		return -EINVAL;
+
+	drm_gem_object_get(obj);
+	ctx->gem_objs[2] = obj;
+
+	return 0;
+}
+
 /*
  * INIT_RELEASE packed layout:
  *   [0] remote_session_id	sizeof(int)	IN
@@ -969,7 +990,8 @@ static int qda_fastrpc_prepare_args_release_process(struct qda_fastrpc_invoke_ct
  */
 static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
 {
-	struct drm_qda_init_create *init = argp;
+	struct qda_init_create_args *create = argp;
+	struct drm_qda_init_create *init = &create->init;
 	struct qda_fastrpc_create_process_inbuf *inbuf;
 	struct qda_dev *qdev = ctx->qdev;
 	struct drm_gem_object *gem_obj;
@@ -1041,12 +1063,19 @@ static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invoke_ctx *c
 	assign_kernel_gem_arg(ctx, 1, kernel_gem, gv + off_comm, inbuf->namelen);
 	/* The image starts at the beginning of the buffer the caller named */
 	ctx->args[2].length = init->filelen;
-	ctx->args[2].handle = init->filehandle;
+	if (create->elf_obj) {
+		err = qda_fastrpc_use_elf_obj(ctx, create->elf_obj, init->filelen);
+		if (err)
+			goto out_put;
+	} else {
+		ctx->args[2].handle = init->filehandle;
+	}
 	assign_kernel_gem_arg(ctx, 3, kernel_gem, gv + off_pages, sizeof(struct qda_phy_page));
 
+out_put:
 	drm_gem_object_put(&kernel_gem->base);
 
-	return 0;
+	return err;
 }
 
 /*
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index 93e44835c88f..0bfca2374a97 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -294,6 +294,23 @@ struct qda_legacy_invoke_arg {
 	s32 fd;
 };
 
+/**
+ * struct qda_init_create_args - Kernel-side arguments for creating a DSP process
+ *
+ * Wraps the UAPI arguments so that a caller with no handle table, such as the
+ * legacy shim, can pass the ELF image as an already imported buffer.
+ */
+struct qda_init_create_args {
+	/** @init: Creation parameters; @init.file must be zero */
+	struct drm_qda_init_create init;
+	/**
+	 * @elf_obj: Buffer holding the ELF image, mapped in the session's
+	 * context bank, or NULL if @init.filehandle names it. Borrowed: the
+	 * caller keeps its reference for the length of the call.
+	 */
+	struct drm_gem_object *elf_obj;
+};
+
 struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev);
 void qda_fastrpc_context_free(struct kref *ref);
 bool qda_fastrpc_claim_send_ref(struct qda_fastrpc_invoke_ctx *ctx);
diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda_fastrpc_shim.c
index fde9dcf7940b..18f2c63437ae 100644
--- a/drivers/accel/qda/qda_fastrpc_shim.c
+++ b/drivers/accel/qda/qda_fastrpc_shim.c
@@ -22,6 +22,11 @@
 /* State of one open /dev/fastrpc-* file */
 struct qda_shim_file {
 	struct qda_session *session;
+	/* Opened through the /dev/fastrpc-<dsp>-secure node */
+	bool secure_node;
+	/* Properties of the qda_shim_dev this file was opened on */
+	bool secure_channel;
+	bool unsigned_support;
 };
 
 /* One misc device node */
@@ -29,6 +34,7 @@ struct qda_shim_node {
 	struct qda_shim_dev *sdev;
 	struct miscdevice miscdev;
 	char *name;
+	bool secure;
 	bool registered;
 };
 
@@ -40,8 +46,8 @@ struct qda_shim_node {
  * offload, always get both, so that untrusted applications can still reach
  * the non-secure node on a secure channel.
  *
- * The two nodes behave identically for now; what separates them is applied
- * to the operations that need it as those are added.
+ * What separates the two nodes is applied to the operations that need it,
+ * using the channel properties recorded here.
  */
 struct qda_shim_dev {
 	struct qda_dev *qdev;
@@ -52,6 +58,8 @@ struct qda_shim_dev {
 	 * apart need it per open file, not just while the nodes are created.
 	 */
 	bool secure_channel;
+	/* Whether this domain supports unsigned PD offload */
+	bool unsigned_support;
 };
 
 static const struct file_operations qda_shim_fops;
@@ -93,6 +101,10 @@ static int qda_shim_open(struct inode *inode, struct file *file)
 		return err;
 	}
 
+	sf->secure_node = snode->secure;
+	sf->secure_channel = snode->sdev->secure_channel;
+	sf->unsigned_support = snode->sdev->unsigned_support;
+
 	file->private_data = sf;
 
 	return 0;
@@ -102,6 +114,7 @@ static int qda_shim_release(struct inode *inode, struct file *file)
 {
 	struct qda_shim_file *sf = file->private_data;
 
+	qda_legacy_ops_table.release(sf->session);
 	qda_legacy_ops_table.session_destroy(sf->session);
 	kfree(sf);
 
@@ -141,6 +154,50 @@ static long qda_shim_alloc_dma_buf(struct qda_shim_file *sf, void __user *argp)
 	return 0;
 }
 
+/*
+ * As in drivers/misc/fastrpc.c: on a secure channel, a client that came in
+ * through the non-secure node may only create an unsigned PD, and only on a
+ * domain that supports unsigned PD offload.
+ */
+static bool qda_shim_session_rejected(struct qda_shim_file *sf, bool unsigned_pd)
+{
+	if (!sf->secure_node && sf->secure_channel)
+		return !sf->unsigned_support || !unsigned_pd;
+
+	return false;
+}
+
+static long qda_shim_init_create(struct qda_shim_file *sf, void __user *argp)
+{
+	struct drm_gem_object *elf_obj = NULL;
+	struct fastrpc_init_create args;
+	int err;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	if (qda_shim_session_rejected(sf, args.attrs & FASTRPC_MODE_UNSIGNED_MODULE))
+		return -ECONNREFUSED;
+
+	/*
+	 * An image is named by descriptor only when there is one, as in
+	 * drivers/misc/fastrpc.c: a caller creating a process with no image
+	 * leaves both fields zero, and fd 0 is not one to import from.
+	 */
+	if (args.filelen && args.filefd) {
+		elf_obj = shim_import_fd(sf->session, args.filefd);
+		if (IS_ERR(elf_obj))
+			return PTR_ERR(elf_obj);
+	}
+
+	err = qda_legacy_ops_table.init_create(sf->session, elf_obj, args.filelen, args.attrs,
+					       args.siglen);
+	if (elf_obj)
+		drm_gem_object_put(elf_obj);
+
+	return err;
+}
+
 static long qda_shim_invoke(struct qda_shim_file *sf, void __user *argp)
 {
 	struct qda_legacy_invoke_arg *largs;
@@ -210,6 +267,8 @@ static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd, void _
 	switch (cmd) {
 	case FASTRPC_IOCTL_ALLOC_DMA_BUFF:
 		return qda_shim_alloc_dma_buf(sf, argp);
+	case FASTRPC_IOCTL_INIT_CREATE:
+		return qda_shim_init_create(sf, argp);
 	case FASTRPC_IOCTL_INVOKE:
 		return qda_shim_invoke(sf, argp);
 	default:
@@ -256,6 +315,7 @@ static int qda_shim_node_register(struct qda_shim_dev *sdev, int i, bool secure)
 		return -ENOMEM;
 
 	snode->sdev = sdev;
+	snode->secure = secure;
 	snode->miscdev.minor = MISC_DYNAMIC_MINOR;
 	snode->miscdev.name = snode->name;
 	snode->miscdev.fops = &qda_shim_fops;
@@ -308,6 +368,7 @@ static int qda_shim_probe(struct auxiliary_device *auxdev,
 	case QDA_DOMAIN_CDSP:
 	case QDA_DOMAIN_GDSP:
 		/* Both nodes, so signed and unsigned PDs are both reachable */
+		sdev->unsigned_support = true;
 		err = qda_shim_node_register(sdev, 0, true);
 		if (!err)
 			err = qda_shim_node_register(sdev, 1, false);
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 0f97067d4499..a6dfacb6e588 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -158,17 +158,36 @@ int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_p
  */
 int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv)
 {
-	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, data, file_priv->driver_priv);
+	struct qda_init_create_args create = {
+		.init = *(struct drm_qda_init_create *)data,
+	};
+
+	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, &create, file_priv->driver_priv);
+}
+
+/**
+ * qda_session_init_create() - Create a DSP process from an imported ELF buffer
+ * @session: Session to create the process for
+ * @create: Creation parameters; @create->init.filehandle and @create->init.file
+ *          must be zero
+ *
+ * For sessions with no handle table to name the ELF buffer by, such as those
+ * of the legacy shim.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create)
+{
+	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, create, session);
 }
 
 /**
  * qda_release_dsp_process() - Tear down a session's DSP process
- * @qdev: QDA device structure
  * @session: Session whose process is released
  *
  * Return: 0 on success, negative error code on failure
  */
-int qda_release_dsp_process(struct qda_dev *qdev, struct qda_session *session)
+int qda_release_dsp_process(struct qda_session *session)
 {
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_RELEASE, NULL, session);
 }
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index da67f863c03c..b2c7bd25b138 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -8,10 +8,13 @@
 
 #include "qda_drv.h"
 
+struct qda_init_create_args;
+
 int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 74ee4995350e..0fb52c48e72b 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -10,6 +10,7 @@
 #include "qda_drv.h"
 #include "qda_fastrpc.h"
 #include "qda_gem.h"
+#include "qda_ioctl.h"
 #include "qda_legacy_ops.h"
 #include "qda_prime.h"
 
@@ -38,6 +39,46 @@ static void legacy_session_destroy(struct qda_session *session)
 	drm_dev_put(drm_dev);
 }
 
+/*
+ * The ELF image of a legacy caller is named by file descriptor, so it arrives
+ * already imported. An image passed as a bare pointer has no buffer to
+ * resolve, so it is only accepted when there is none, i.e. an empty image.
+ */
+static int legacy_init_create(struct qda_session *session, struct drm_gem_object *elf_obj,
+			      u32 filelen, u32 attrs, u32 siglen)
+{
+	struct qda_init_create_args create = {
+		.init = {
+			.filelen = filelen,
+			.attrs = attrs,
+			.siglen = siglen,
+		},
+		.elf_obj = elf_obj,
+	};
+
+	if (!elf_obj && filelen)
+		return -EOPNOTSUPP;
+
+	return qda_session_init_create(session, &create);
+}
+
+/*
+ * The init memory is the process heap, which the DSP uses for as long as the
+ * process exists, so the release is attempted whether or not the transport is
+ * still there: dropping the heap early would take memory the DSP may still be
+ * writing into. A request that fails because the channel has gone is the one
+ * case where the DSP is known to be finished with it, so no unplug check is
+ * made here either.
+ */
+static int legacy_release(struct qda_session *session)
+{
+	/* Only a session that created a process has one to release */
+	if (!READ_ONCE(session->init_mem_gem_obj))
+		return 0;
+
+	return qda_release_dsp_process(session);
+}
+
 /*
  * As the GEM_CREATE ioctl, but exporting a DMA-BUF rather than installing a
  * handle: a session the shim created has no DRM file to hold handles, and the
@@ -81,6 +122,8 @@ static int legacy_invoke(struct qda_session *session, u32 handle, u32 sc,
 const struct qda_legacy_ops qda_legacy_ops_table = {
 	.session_create = legacy_session_create,
 	.session_destroy = legacy_session_destroy,
+	.init_create = legacy_init_create,
+	.release = legacy_release,
 	.alloc_dmabuf = legacy_alloc_dmabuf,
 	.import_dmabuf = legacy_import_dmabuf,
 	.invoke = legacy_invoke,
diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_legacy_ops.h
index ba1ce3c0a22b..05bd1f806c9a 100644
--- a/drivers/accel/qda/qda_legacy_ops.h
+++ b/drivers/accel/qda/qda_legacy_ops.h
@@ -30,6 +30,11 @@ struct qda_legacy_ops {
 	struct qda_session *(*session_create)(struct qda_dev *qdev);
 	/** @session_destroy: Close a session */
 	void (*session_destroy)(struct qda_session *session);
+	/** @init_create: Create a DSP process from an imported ELF image */
+	int (*init_create)(struct qda_session *session, struct drm_gem_object *elf_obj,
+			   u32 filelen, u32 attrs, u32 siglen);
+	/** @release: Release the session's DSP process, if it has one */
+	int (*release)(struct qda_session *session);
 	/** @alloc_dmabuf: Allocate a buffer and export it as a DMA-BUF */
 	struct dma_buf *(*alloc_dmabuf)(struct qda_session *session, u64 size);
 	/** @import_dmabuf: Map a DMA-BUF into a session's context bank */

-- 
2.34.1

