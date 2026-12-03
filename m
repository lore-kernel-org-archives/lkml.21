Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342153;
	b=DMWYNISMIyESVgG7Jbq2iQfsGDpILtVT04C3kpeP5uHT5aGOg/JMpBBbZd5OpfCRl5wG
	 flh798ah8YF+FwP0ZM8sMiNhoXo0kaelZD9/3lIQlNHdMLjukEDCyjIlu4JNWKETW4XOX
	 /e0gQphA8xxHq1NFmP7XXhCXP5FZ3sL5YN7qF6IEkxTjewhm8aqQpDTXrwHzO+4iVXdA9
	 RSry2bp0qfZP8YL1aqFyQA1nKWS5FhDUGnRjpD4ZBqQ4pWmBe6B7pED1+oojZ+GGQuQ+W
	 ovNNoL20xnD5NGMav5vKHtl5uOBpv9lL9La2QYR/CCBJbREwSPuZe4dxRAcPR67DHRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E13lQKlyUDvLT8nWQXXTKI7YXZ7w0w7/L07jVqZsgpw=;
	b=X7kRxE48FWSbdwVEYkMtBC6e1rXlYAwltexrAcxrpugx+ZdBMGE4+IACKGESXLUsn9xI
	 1C9PJ/bKwJy3Y9M1bHNldlCIc4nkcAq8hVv4QtxszuvtvdQOVRWa2IM7TXfBvXtnFij6A
	 fDxyC1z8PeuWJs3ULeVNtgwtaiFEzq/Mg9Exv7iGfU8TMu78W0toCNwvJafj9Ko2BvR1o
	 ViXlWQXVaoDYEmcP1AsGIDZJZKqYIZtFZaukl9JDy45DYPMi6vJ1EKedfCh6ApnYKMOdL
	 fn2FSqlSM7k4WP9HaFKJzsb2oiO/CNMNfBJeRlYgJ6HlOWKhwF8FGq5R3Z9H6y/syXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BI2ZuB4g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bLcEAS9c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D427D606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D427D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BI2ZuB4g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bLcEAS9c
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6DK8988880
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 23:55:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=E13lQKlyUDvLT8nWQXXTKI
	7YXZ7w0w7/L07jVqZsgpw=; b=BI2ZuB4gVYwBl6y30gc4eXZ4ZCTvkIOhKxIaEY
	wpDUozKAlGL+UdOwxLc3tt97XUmpJ92azngGoLutA9gQ3hjGENOyWsKYv14TWVkU
	kjj1eu/I5Bh5CISWApCXbUzfVGPRwZnnM2QXfsKR28IR2N8jK79epyqjr6ahT0Js
	9cBzbc2e/uXgQcA0EEPZanOZvx1sOEPNg2h/T9Oy+IEYVqg+TGNiNCNI0gLMPFxz
	frctmMLq7e20Ij1y/XzapKU2Yks7xv+qFdaTekRPXHAq1reoXE5TLjnB1B2SuBAn
	qBTv2VBhgkROh/8DNPaxfB9CWQDZy1dwqlDfwP97uJI1IQMQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20rnmd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:55:51 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387504ebc5cso43056eec.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796342151; x=1796946951; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E13lQKlyUDvLT8nWQXXTKI7YXZ7w0w7/L07jVqZsgpw=;
        b=bLcEAS9cVxMmS5Gx5ewI+QlNJ2wwxuzE7f+8bTtTD8uiejN4oJnomPk0o0HauaT1BY
         2hm+Iqpr8D/abZQsPqZ6DcERTUJze+c8oqCqqaVfqk1aQg3yig/KwBwvZAgoFCbTkXJH
         CX42oRjtTRMGBKg6B2sA/bPX/M3ynFeJT+bTuiyTTjk9SAKe6BLCGNqz3EaEU9hQF6TL
         XATlKVBdlc4sGyGyvue0fZMklx0ZAbPzWFH58xaQMAPxTWB3WhQAqiW+ttFyrKq7sogK
         FyaafXpj+UnsfXdVvrRAElpBREVXu9o8zUBodufAOSuNADpkS3O7C1a2n28D/lxGoW5m
         crxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342151; x=1796946951;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E13lQKlyUDvLT8nWQXXTKI7YXZ7w0w7/L07jVqZsgpw=;
        b=Zc8for4P56dLBS1DkpN8dYNQzwBTiSB+Bs06T+H8SpdsfUQxW3M8Hdc+GgDv88DCZJ
         YngcunDlA6qjWi/Deod68aN4FuUiZcJdQ9MLAEfwOrZtStNcgUJ6OnZXZcoZFMToQCSw
         utRmQA98YBS6e3/wHPcW1f6ajci9/e0kO9F/V01LNQb1OdhxPuNrd+BwSfIhXeUyKj+v
         o/nsN4+JDMwUTfH0rDIuWrUz00R+s1IPP4eaQtQGCYICdq6IV01akmrscbTtKtKXF8Or
         ipJhkdaCTS5NnmL3WC5+/RTMXKsmdHjLAXhBlrZNxc0eG0vKfxwuJh9yL6CQFWRO9Yqr
         vklQ==
X-Forwarded-Encrypted: i=1; AL+hErGnT3TJTJXHA6fmMGGtWQ2j5EB6FVkKBx7gvZYx9s5kehxJeeD02QqgkkjIIlOK7D++1LCQMdFbVLX8OXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eqm3F8JXKqVjns0ZRtVKBsU8X3dIyInacoC9UxJhbZd2EprT5
	6w1X3gNoCwwiSqmGlD0cZZh0cYA8sv6ZxFH60uAfqxWRMyHV0BHO23GFHAcBj1Ta7GfZFVGeb7f
	C9OInXlArDs6YOnlSP4L0V9mJoMX5P5ObrZPMuI0ylmAYJs3p+FdH+xseMdBVU66OBio=
X-Gm-Gg: AZFdTZfL6davQLN6AAiwMbAXjXxgDrF5uANfIOP/REFwMpvBkiEXzQ/LNJbBQRSIQdo
	3mR4N/W24GIEShTXyO0mg3MkzYtTg/hinNTSlilDU4Jmox8LMAJDnwHcLqrtFZOpeQCQmB/iWbp
	5LmUlhPqSASmkK2tXDsb0q2KQUKLsedlqHJce1OdJUIEXvfQuJvpPll4Ooy3qXptdDAL1kgGSFa
	H9G0vr2Nn9OzGYib5lu++vqfE29wB6wqchc59Kr+eu51FmiZh2/fS6p/3AyRq+VciutlixpZZ6b
	zIy6dwdUXsAZBGSy3ovnKqOyocn4+cJS+hbOz9NEqS4jj8zDpQ4MbFQHu/QfQEwrtiYgqjgpPej
	EsANBt8wkHfgkmIMvtV4S6xOkwyEvcq+vb4eOCCC1EbLXN8CQTupjxZ/8sxx3veWCVsjP6yYk7G
	iP1uogx8PTXbUNVGiJfmThFhvjTuPG+ppw
X-Received: by 2002:a05:693c:8301:b0:386:a698:6755 with SMTP id 5a478bee46e88-38751e50072mr504799eec.0.1796342150606;
        Thu, 03 Dec 2026 15:55:50 -0800 (PST)
X-Received: by 2002:a05:693c:8301:b0:386:a698:6755 with SMTP id 5a478bee46e88-38751e50072mr504767eec.0.1796342149928;
        Thu, 03 Dec 2026 15:55:49 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm1141237eec.4.2026.12.03.15.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:55:49 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Subject: [PATCH v13 0/6] Implement Region of Interest(ROI) support
Date: Thu, 03 Dec 2026 15:55:43 -0800
Message-Id: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH8BEmsC/3XSwW7DIAwG4Fepcl4qjIHATnuPaarAmDVSm2zJV
 m2q+u4jPSyRKBckkPiwzX9tZp56npvn3bWZ+NLP/TjkDeDTrqGjH9657WM+aKSQRhgwLQ90mMb
 +wIMPJ25VRKtJdRY9N/nSx8Sp/7mLr295f+znr3H6vT9wgeW0Sl2gFW3iRKS4MwnxZZzn/ee3P
 9F4Pu/z0iziRa5KB6pQZFYMGovJxUCcKgquihWlgllhgcFI6WVUtqKojQJQKCorQI69VEKHUFP
 0VtGForMSOTqlkkjU1Toyq+IeKCYr0sWoyAaiVFO6jSLLuXTLdJPvFKBPEqmi2I2ColDsUgs5Y
 RMKdqb20+5fASHKjlxWLALJXIymABUFxIZ5FDuRnUA6ROxCzh3XnDW+ALJsCpb8khDBafYQbLW
 eNcCZwdJZEkysCWR03vCjGd9utz+3HZRavAMAAA==
X-Change-ID: 20260616-enc_roi_enable-4d385c4783ae
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796342148; l=8023;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=ap9kZpcWtkyzkJLuuBjuu22iw5OwNPWZNAidwy4kbEA=;
 b=+oGobAafTbN33Q1F6dY9xIA6LqwlOT24Mdp1a2k27Yk5EOXfCWR5tUI0t+Sic/GtrDq6CpC9d
 ysDtTYMHlelArv4caBCshvD9pK85MXNVabH5GNYytAtpM4WgWvdTI0G
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=YYIodARf c=1 sm=1 tr=0 ts=6b120187 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8 a=l3oWgaDpQndWrbxot-sA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 3y3OOlMLtHhnp5vfWbgeQiyRCkRzYSUL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX6+T/ZdmpC1E/
 3qCXA4qGmQ05DlRaEl9pv1Dtrskz2cPJ5/eIoVLrVD+YvQJ7DXBd82evjLyejAYiDRORgOxGuro
 V09vtj+RN0PT0j4V92pRNsWNqHkX480=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX89otPGBj2PNc
 jbnLIfRqn+BLXaKgDR53DeAmRNKlwf1cqGOmfz8fHT36dFasQwg5LO/f7jVtAASt3yoTegYr+ah
 AIB3Lc9VUNWQMmDIUYnwgpcOB4CVmnIkTU37fFSl5K/0+VpCAiQgtGLTYBtTud+xLArTdXPIVVG
 V2Qn1xEIK9LmDnlD/dzSkML7z7HRLL6gSMRKgMNNX5UqvcuNqq9fNYfpAB476Mq7QhJhIqKCU1K
 fN1XWKnjC19XlZsKma1vHUkwr3Vy/sc/RGbak7hOlXO2sPK3XwsanPYUpJYM8YsoqMqgQzf70pp
 99sAnyewnOyNMWlbleyOG4NMKgWmtSquvijhCjP+fop1RoCqmedqaNoSQt4EF6WBiXVgJ/FVX8q
 IZYqIMH2Y+8d3IRKQSFi4Y+/d4U1QO+q0ggC1nX2z+08eiQlk4ogOPHWTanZuveQmn28icWN23q
 KvvoBGRXqqqCo4xLAxw==
X-Proofpoint-ORIG-GUID: 3y3OOlMLtHhnp5vfWbgeQiyRCkRzYSUL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030095

Hi all,

This patch set implements region of interest(ROI) support for
video encoder to be configured as a MB based delta_qp for
the whole frame. Custom controls V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP
and V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE are implemented to achieve this. 
Corresponding support is added in iris encoder to implement this
feature.

This submission and design is based on the feedback received
from community for the RFC[1] series posted earlier. 
Initial testing is done by adding support to v4l2-ctl[2] to test this
control setting and its functionality.

[1]https://lore.kernel.org/linux-media/20260113-iris_enc_roi-v1-0-6c86eba38587@oss.qualcomm.com
[2]https://lore.kernel.org/linux-media/20260616-enc_roi_enable-v1-1-252792d27894@oss.qualcomm.com

Results:

v4l2-ctl -d /dev/video1 --list-ctrls
...
enc_mb_roi_delta_qp 0x00990b92 (s8)     : min=-31 max=30 step=1 default=0 dims=[139264] flags=has-payload
        roi_mb_size 0x00990b93 (u8)     : min=16 max=32 step=1 default=16 value=16 flags=has-payload

v4l2-compliance -d /dev/video1
...
Buffer ioctls:
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)
        test blocking wait: OK

Total for iris_driver device /dev/video1: 48, Succeeded: 48, Failed: 0, Warnings: 0

./v4l2-ctl --verbose -d /dev/video1 --set-fmt-video-out=width=176,height=144,pixelformat=NV12 --set-fmt-video=pixelformat=H264 --set-ctrl=enc_mb_roi_delta_qp=-20,-2,-22,9,-16,-2,14,-9,-19,3,-26,19,-23,30,1,0,-6,-7,7,2,-2,15,-15,-24,-24,-26,-26,5,-1,-1,9,-11,15,-25,-11,26,-11,7,-26,-27,-8,-18,7,-4,-12,-23,-11,22,-7,7,-14,24,6,-8,-7,2,7,-26,2,-25,-1,-3,-4,-6,-26,-11,7,16,-30,-22,-15,30,-14,-29,-11,-8,8,6,19,15,-17,21,-27,30,-17,-28,-10,-20,1,22,29,-19,-2,28,10,12,-10,7,-4 --stream-mmap --stream-out-mmap --stream-from=/media/foreman_qcif_nv12.yuv --stream-to=roi_try.h264 --stream-count=10

Validated on SM8550 MTP.

Thanks,
Deepa

Signed-off-by: Deepa Guthyappa Madivalara
<deepa.madivalara@oss.qualcomm.com>

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
Changes in v13:
- Rebased onto media-committers next.
- Added tags accidentally dropped in v12
- Link to v12: https://lore.kernel.org/r/20261203-enc_roi_enable-v12-0-ce5c12d9a6ec@oss.qualcomm.com

Changes in v12:
- Add VIVID_CID_S8_4D_ARRAY to the vivid driver to test TYPE_S8 (Hans)
- Link to v11: https://lore.kernel.org/r/20261120-enc_roi_enable-v11-0-c00b95ea1b81@oss.qualcomm.com

Changes in v11:
- Fix kernel test robot or Media CI issue.
- Rebase onto media-committers next
- Reported-by: kernel test robot <lkp@intel.com>
  Closes: https://lore.kernel.org/oe-kbuild-all/202610182259.q2CvO4TK-lkp@intel.com/
- Link to v10: https://lore.kernel.org/r/20261016-enc_roi_enable-v10-0-bc5bd37b6f3e@oss.qualcomm.com

Changes in v10:
- Do not enable ROI subscription for unsupported platforms (Bryan)
- Address comments to use BIT, DIV_ROUND_UP, ALIGN and others for clarity (Bryan)
- Link to v9: https://lore.kernel.org/r/20261005-enc_roi_enable-v9-0-831c24135cb1@oss.qualcomm.com

Changes in v9:
- Fix Media CI error.
- Rebase onto media-committers next
- Reported-by: kernel test robot <lkp@intel.com>
  Closes: https://lore.kernel.org/oe-kbuild-all/202610051710.bnOqLkUl-lkp@intel.com/
- Link to v8:
  https://lore.kernel.org/r/20260930-enc_roi_enable-v8-0-2c908f30e963@oss.qualcomm.com

Changes in v8:
- Moved p_s8 below p_u8 (Hans)
- Update Documentation for V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP (Nicolas)
- Update returns to a sngle line (Vishnu)
- Update n_shift calculation logic to ilog2 (Vishnu)
- Link to v7: https://lore.kernel.org/r/20260924-enc_roi_enable-v7-0-6fa7413af23c@oss.qualcomm.com

Changes in v7:
- Add V4L2_CTRL_TYPE_S8 to v4l2_ctrl_type_op_validate and check_range (Hans)
- Rebased onto media-committers next.
- Link to v6: https://lore.kernel.org/r/20260915-enc_roi_enable-v6-0-29dd4c8bccff@oss.qualcomm.com

Changes in v6:
- Update documentation from custom to array, __s8 to __s8 array (Hans)
- Update documentation and handling for non MB Size aligned frame resolution (Hans)
- Rework patch 1 and 2 to add V4L2_CTRL_TYPE_S8 type first followed by ROI control (Hans)
- Simplify handling for V4L2_CTRL_TYPE_S8 in v4l2-ctrls-core.c (Hans)  
- Link to v5: https://lore.kernel.org/r/20260815-enc_roi_enable-v5-0-ded944f0fc7f@oss.qualcomm.com

Changes in v5:
- Fix Media CI errors.
- Rebase onto media-committers next.
- Link to v4: https://lore.kernel.org/r/20260811-enc_roi_enable-v4-0-1c9ea2405bb8@oss.qualcomm.com

Changes in v4:

- Updated Documentaion, clean stray lines (Bryan)
- Use BIT(16) for header version (Bryan)
- Split patch3 in the series to reflect enumeration of
  the platform and adding metadata support and implementation (Bryan)
- Link to v3: https://lore.kernel.org/r/20260804-enc_roi_enable-v3-0-e03b622a2d48@oss.qualcomm.com

Changes in v3:
- Updated Documentation (Hans) 
- Reuse ROUND_TO_RANGE_RANGE for p_s8 (Hans)
- Rebase onto media-committers next.
- Link to v2: https://lore.kernel.org/r/20260714-enc_roi_enable-v2-0-63683f9dbcef@oss.qualcomm.com

Changes in v2:
- Fix issues detected by Media CI robot and kernel test robot.
  Reported-by: kernel test robot <lkp@intel.com>
  Closes: https://lore.kernel.org/oe-kbuild-all/202606171554.03yt9utn-lkp@intel.com/
- Rebase onto media-committers next.
- Update to handle p_s8 in std_validate_elem correctly. 
- Link to v1: https://lore.kernel.org/r/20260616-enc_roi_enable-v1-0-fefcc4e76f33@oss.qualcomm.com

---
Deepa Guthyappa Madivalara (6):
      media: v4l2-core: add new control type V4L2_CTRL_TYPE_S8
      media: uapi: Introduce new control for video encoder ROI
      media: iris: Add ROI delta QP control support for HFI Gen2 encoders
      media: iris: Add HFI metadata buffer delivery support for Gen2 encoders
      media: iris: Add BUF_ROIMB_DELTAQP metadata buffer for ROI delta QP
      media: vivid: add VIVID_CID_S8_4D_ARRAY control

 .../userspace-api/media/v4l/ext-ctrls-codec.rst    |  27 +++++
 .../media/v4l/videodev2.h.rst.exceptions           |   1 +
 .../userspace-api/media/v4l/vidioc-g-ext-ctrls.rst |   4 +
 .../userspace-api/media/v4l/vidioc-queryctrl.rst   |   6 ++
 drivers/media/platform/qcom/iris/iris_buffer.c     | 114 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_buffer.h     |  22 ++++
 drivers/media/platform/qcom/iris/iris_ctrls.c      | 114 ++++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_ctrls.h      |   2 +
 drivers/media/platform/qcom/iris/iris_hfi_common.h |   1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   |  14 +++
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  63 ++++++++++++
 .../platform/qcom/iris/iris_hfi_gen2_defines.h     |   3 +
 .../platform/qcom/iris/iris_hfi_gen2_packet.c      |   6 +-
 .../platform/qcom/iris/iris_hfi_gen2_packet.h      |   3 +
 .../platform/qcom/iris/iris_hfi_gen2_response.c    |  29 ++++++
 .../platform/qcom/iris/iris_platform_common.h      |   5 +
 drivers/media/platform/qcom/iris/iris_venc.c       |   4 +
 drivers/media/platform/qcom/iris/iris_vidc.c       |   2 +
 drivers/media/test-drivers/vivid/vivid-ctrls.c     |  14 +++
 drivers/media/v4l2-core/v4l2-ctrls-api.c           |   1 +
 drivers/media/v4l2-core/v4l2-ctrls-core.c          |  19 ++++
 drivers/media/v4l2-core/v4l2-ctrls-defs.c          |  10 ++
 include/media/v4l2-ctrls.h                         |   2 +
 include/uapi/linux/v4l2-controls.h                 |   2 +
 include/uapi/linux/videodev2.h                     |   2 +
 25 files changed, 466 insertions(+), 4 deletions(-)
---
base-commit: ccf78740d63813c452c035b57d17a650492562fa
change-id: 20260616-enc_roi_enable-4d385c4783ae

Best regards,
-- 
Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>

